# NimbusExhibition - Project Review
**Date**: 2026-02-02
**File Count**: 7
**Status**: completed

## Summary
- Total Issues: 35
- High Severity: 5
- Medium Severity: 17
- Low Severity: 13

## Findings by Category

### naming (0 issues)
No naming violations found. All objects follow proper naming conventions without spaces.

### dataModel (4 issues)
- **[MEDIUM]** Milestone Status uses Option instead of Enum - `ProjectMilestone.Table.al:44-50`
  - Field 40 Status is Option (Pending, In Progress, Completed, Overdue)
  - Should be extensible Enum for consistency with Event and Registration patterns
  - PTEs cannot add custom milestone statuses

- **[MEDIUM]** Task Approval Status uses Option instead of Enum - `JobTask.TableExt.al:27-33`
  - Field 82013 "Approval Status" is Option (Pending, Approved, Rejected)
  - Should be extensible Enum for flexibility
  - Inconsistent with module pattern of using Enums

- **[MEDIUM]** Conservation Context as Text - `Job.TableExt.al:17-21`
  - Field 82011 is Text[100] for conservation context
  - Should be structured data (table with context types, requirements, restrictions)
  - Cannot filter or report by context type

- **[LOW]** Task Template Code with no template table - `JobTask.TableExt.al:9-13`
  - Field 82010 "Task Template Code" defined but no Task Template table exists
  - TableRelation missing - no validation of template codes
  - Suggests incomplete feature implementation

### businessLogic (5 issues)
- **[HIGH]** UpdateMilestoneStatus uses Integer parameter - `ProjectManagement.Codeunit.al:5`
  - NewStatus parameter is Integer instead of Option/Enum
  - No validation of status values
  - Could set invalid status (e.g., status = 99)
  - Line 12: ProjectMilestone.Status := NewStatus direct assignment without validation

- **[HIGH]** IsProjectOnTrack counts same milestone twice - `ProjectManagement.Codeunit.al:48-60`
  - Lines 48-50: Counts milestones with Status = Overdue
  - Lines 53-60: Counts milestones not completed and past due date
  - If milestone is already marked Overdue, it gets counted twice
  - Should use OR logic not additive counting

- **[MEDIUM]** No validation of Milestone Date vs Job dates - `ProjectMilestone.Table.al:32-36`
  - Milestone Date has no relation to Job start/end dates
  - Could create milestones before job starts or after job ends
  - Should add OnValidate to check against Job."Starting Date" and Job."Ending Date"

- **[MEDIUM]** Dependency Task No. not validated - `JobTask.TableExt.al:15-19`
  - Field 82011 "Dependency Task No." has no TableRelation
  - Could reference non-existent task or task from different job
  - No validation of circular dependencies

- **[LOW]** Approval Required without workflow - `JobTask.TableExt.al:21-25`
  - Field 82012 "Approval Required" is Boolean
  - But no approval workflow implementation
  - Approval Status field exists but no codeunit to process approvals

### performance (7 issues)
- **[HIGH]** Missing SetLoadFields before Get - `ProjectManagement.Codeunit.al:9`
  - ProjectMilestone.Get(EntryNo) without SetLoadFields
  - Loads all fields when only Status and Completed Date are modified

- **[MEDIUM]** Missing SetLoadFields in GetNextMilestone - `ProjectManagement.Codeunit.al:35`
  - ProjectMilestone.FindFirst() without SetLoadFields
  - Only needs "Entry No." for return value

- **[MEDIUM]** Missing SetLoadFields in IsProjectOnTrack - `ProjectManagement.Codeunit.al:49,57`
  - Two Count() operations without SetLoadFields
  - Line 49: Count where Status = Overdue
  - Line 57: FindSet() without SetLoadFields in loop

- **[MEDIUM]** Inefficient milestone counting - `ProjectManagement.Codeunit.al:49-60`
  - Two separate queries to count overdue milestones
  - Could be single query with complex filter
  - Lines 53-60: Uses FindSet with loop instead of Count

- **[LOW]** No SIFT key for milestone counting - `ProjectMilestone.Table.al:72-77`
  - Keys include "Job No.", Status but no SumIndexFields
  - IsProjectOnTrack counts by status frequently
  - Add SumIndexFields for better performance

- **[LOW]** FlowField without optimization - `Job.TableExt.al:23-29`
  - "Milestone Count" is FlowField counting Project Milestone records
  - No SIFT key on ProjectMilestone to optimize this calculation
  - CalcFormula causes full table scan filtered by Job No.

- **[LOW]** Repeated ProjectMilestone queries - `ProjectManagement.Codeunit.al:32-34,48-50,53-57`
  - Three separate SetRange calls on same table in different procedures
  - Could benefit from caching if called in sequence

### security (6 issues)
- **[HIGH]** Missing Permission Sets - All files
  - No permission set XML files found for NimbusExhibition extension
  - Project objects need explicit permissions (82030 range)

- **[MEDIUM]** No permission check in UpdateMilestoneStatus - `ProjectManagement.Codeunit.al:5`
  - Anyone with codeunit access can update milestone status
  - Should validate user is project manager or team member

- **[MEDIUM]** No audit trail for milestone status changes - `ProjectManagement.Codeunit.al:12,24`
  - Status changes not logged (line 12)
  - Completed Date cleared (line 21) without audit
  - No history of who changed status and when

- **[LOW]** No audit trail for approval status - `JobTask.TableExt.al:27-33`
  - Approval Status can be changed without logging
  - No record of who approved/rejected and when

- **[LOW]** Conservation Context visible to all - `Job.TableExt.al:17-21`
  - May contain sensitive information about species or locations
  - Should consider field-level security or encryption

- **[LOW]** No validation of task approval hierarchy - `JobTask.TableExt.al`
  - Approval fields exist but no role-based approval workflow
  - Anyone with write access can set Approval Status = Approved

### errorHandling (4 issues)
- **[HIGH]** Legacy Error() pattern - `ProjectManagement.Codeunit.al:10`
  - Error('Milestone %1 does not exist.', EntryNo) uses legacy pattern
  - Should use ErrorInfo with navigation to Project Milestone List

- **[MEDIUM]** No validation for invalid status values - `ProjectManagement.Codeunit.al:5,12`
  - NewStatus parameter is Integer (line 5)
  - No validation before assignment (line 12)
  - Could crash if NewStatus > 4 (max option value)

- **[LOW]** Silent failure in GetNextMilestone - `ProjectManagement.Codeunit.al:39`
  - Returns 0 if no pending milestone found
  - Caller must check return value but no error/warning message
  - Consider returning error or using Boolean success pattern

- **[LOW]** No try-catch for database operations - `ProjectManagement.Codeunit.al:24`
  - ProjectMilestone.Modify(true) could fail
  - No error handling for validation or lock failures

### extensibility (6 issues)
- **[HIGH]** Missing integration events - `ProjectManagement.Codeunit.al`
  - No OnBeforeUpdateMilestoneStatus / OnAfterUpdateMilestoneStatus events
  - No OnBeforeGetNextMilestone / OnAfterGetNextMilestone events
  - No OnBeforeIsProjectOnTrack / OnAfterIsProjectOnTrack events
  - Cannot extend milestone status logic or tracking

- **[MEDIUM]** Options should be Enums - Already noted in dataModel
  - Milestone Status and Approval Status use Option type
  - Should be extensible Enums

- **[MEDIUM]** Hardcoded error message - `ProjectManagement.Codeunit.al:10`
  - Error message not using Label
  - String literal 'Milestone %1 does not exist.'
  - Should be Label for translation support

- **[LOW]** UpdateMilestoneStatus hardcoded logic - `ProjectManagement.Codeunit.al:14-22`
  - Status::Completed check uses magic value (line 15)
  - Completed date logic cannot be extended
  - No event to allow custom status transition rules

- **[LOW]** IsProjectOnTrack hardcoded logic - `ProjectManagement.Codeunit.al:42-62`
  - "On track" definition hardcoded (no overdue milestones)
  - Cannot extend to include budget, resource, or other criteria
  - Should use event pattern for extensible tracking logic

- **[LOW]** No interface for project tracking - Overall architecture
  - Project tracking logic hardcoded in single codeunit
  - Cannot substitute alternative tracking strategies

### ux (5 issues)
- **[MEDIUM]** Missing AboutTitle and AboutText - `ProjectMilestoneList.Page.al`
  - Page lacks AboutTitle/AboutText properties
  - Users won't understand milestone list purpose

- **[MEDIUM]** Project Milestone List has no actions - `ProjectMilestoneList.Page.al`
  - No actions to update status, complete milestone, or check dependencies
  - Users must edit fields directly
  - Should have actions like: Mark Complete, Mark Overdue, View Job

- **[MEDIUM]** Service Project Card lacks milestone actions - `ServiceProjectCard.PageExt.al:34-40`
  - Shows Milestones part but no actions to create or manage them
  - Should add actions in page extension area

- **[LOW]** Milestone status not using styling - `ProjectMilestoneList.Page.al:32-36`
  - Status field has no StyleExpr
  - Should use colors (green for Completed, red for Overdue, yellow for In Progress)

- **[LOW]** Service Project List shows raw fields - `ServiceProjectList.PageExt.al:11-20`
  - Event No. and Conservation Context shown as plain fields
  - No DrillDown actions to navigate to Event Card
  - No validation indication for conservation requirements

### Sustainability (2 issues)
- **[LOW]** No object-level XML comments - Multiple files
  - ProjectManagement.Codeunit.al: No codeunit summary comment
  - ProjectMilestone.Table.al: No table summary comment
  - Job.TableExt.al: No table extension summary comment
  - JobTask.TableExt.al: No table extension summary comment
  - ServiceProjectList.PageExt.al: No page extension summary comment
  - ServiceProjectCard.PageExt.al: No page extension summary comment

- **[LOW]** No procedure documentation - `ProjectManagement.Codeunit.al`
  - UpdateMilestoneStatus: No XML summary explaining purpose, params
  - GetNextMilestone: No XML summary explaining return value logic
  - IsProjectOnTrack: No XML summary explaining "on track" definition
  - Compare to Education module with excellent XML documentation

## Files Reviewed
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Project/Cod82030.ProjectManagement.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Project/Pag-Ext82030.ServiceProjectList.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Project/Pag-Ext82031.ServiceProjectCard.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Project/Pag82030.ProjectMilestoneList.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Project/Tab-Ext82020.Job.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Project/Tab-Ext82021.JobTask.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Project/Tab82030.ProjectMilestone.al

## Notes
**CRITICAL ISSUES**:
1. UpdateMilestoneStatus accepts Integer instead of Option/Enum (no validation, could set invalid status)
2. IsProjectOnTrack double-counts overdue milestones (lines 48-50 and 53-60)
3. Missing integration events prevents extending milestone workflow
4. Legacy Error() pattern instead of ErrorInfo

**DATA MODEL CONCERNS**:
1. Task Template Code field exists but no Task Template table (incomplete feature)
2. Dependency Task No. has no validation (could reference non-existent task)
3. Approval workflow fields exist but no implementation
4. Options should be extensible Enums

**POSITIVE**:
1. Clean table structure with proper keys for milestone ordering
2. FlowField for Milestone Count on Job is good pattern
3. Clear separation of milestone management logic

**RECOMMENDED FIXES**:
1. **URGENT**: Change UpdateMilestoneStatus parameter from Integer to Option/Enum with validation
2. **URGENT**: Fix IsProjectOnTrack to avoid double counting (use OR logic, not additive)
3. Convert Milestone Status to extensible Enum
4. Convert Approval Status to extensible Enum
5. Replace Error() with ErrorInfo pattern
6. Add OnBeforeUpdateMilestoneStatus/OnAfterUpdateMilestoneStatus events
7. Add validation for Milestone Date against Job dates
8. Add TableRelation for Dependency Task No. with same Job No. filter
9. Add SetLoadFields before all Get() and FindSet() operations
10. Create Task Template table if feature is intended
11. Add actions to Project Milestone List (Mark Complete, Update Status, View Job)
12. Add StyleExpr for milestone status visual indicators
13. Add XML summary comments to all objects and procedures
14. Create permission set XML file
15. Add SIFT keys for milestone counting by status
16. Add audit trail for milestone and approval status changes
17. Consider structured Conservation Context table instead of free text
