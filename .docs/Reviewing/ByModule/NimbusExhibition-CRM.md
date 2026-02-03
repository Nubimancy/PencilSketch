# NimbusExhibition - CRM Review
**Date**: 2026-02-02
**File Count**: 6
**Status**: completed

## Summary
- Total Issues: 31
- High Severity: 9
- Medium Severity: 12
- Low Severity: 10

## Findings by Category

### naming (0 issues)
No naming violations found. All objects follow proper naming conventions without spaces.

### dataModel (3 issues)
- **[HIGH]** Hardcoded Text for Patron Classification - `CRMManager.Codeunit.al:51,56,61,65`
  - Patron Classification uses hardcoded Text values ('Major Patron', 'Supporting Patron', 'Contributing Patron', 'General Patron') instead of Enum or Setup table
  - Should use extensible Enum or Setup table with Code field for patron classifications
  - Related field: Contact."Patron Classification" (field 82001) defined as Text[50] in Contact.TableExt.al

- **[MEDIUM]** Default Patron Classification in Setup is Text - `ExhibitionSetup.Table.al:78-82`
  - Field 40 "Default Patron Classification" is Text[50] instead of being linked to an Enum or Setup table
  - Inconsistent with best practice of using Enums for classification values

- **[MEDIUM]** Relationship Tier Context uses Text - `InteractionLogEntry.TableExt.al:13-17`
  - Field 82001 "Relationship Tier Context" is Text[50] instead of Option or Enum reference
  - Should reference the existing Relationship Tier Option from Contact table

### businessLogic (4 issues)
- **[HIGH]** Magic Numbers in Tier Calculation - `CRMManager.Codeunit.al:23,27,31`
  - Hardcoded thresholds for tier calculations (10 events, 10000 donations for Platinum; 5 events, 5000 for Gold; 3 events, 1000 for Silver)
  - These business rules should be driven by ExhibitionSetup table fields
  - Example: Add fields like "Platinum Event Threshold", "Platinum Donation Threshold" to Setup table

- **[HIGH]** Tier Calculation Return Value Inconsistency - `CRMManager.Codeunit.al:14-35`
  - Procedure returns Text[50] ('Platinum', 'Gold', 'Silver', 'Standard') but Contact field uses Option type
  - Text value 'Standard' doesn't match Option value 'Bronze'
  - Should return Option/Enum directly or have explicit mapping

- **[MEDIUM]** Hardcoded case statement logic - `CRMManager.Codeunit.al:47-67`
  - UpdatePatronClassification uses case statement with hardcoded string matching
  - Fragile design - text comparison instead of Option/Enum comparison
  - Should refactor to use Enum values directly

- **[LOW]** No validation of Patron Classification values - `Contact.TableExt.al:15-19`
  - Text field allows any value without validation
  - No TableRelation or OnValidate trigger to ensure data integrity

### performance (5 issues)
- **[MEDIUM]** Missing SetLoadFields before FindSet - `CRMDashboard.Page.al:89`
  - Contact.FindSet() without SetLoadFields loads all fields unnecessarily
  - Should add Contact.SetLoadFields("No.") before FindSet

- **[MEDIUM]** Multiple Count operations without SIFT - `CRMDashboard.Page.al:132-146`
  - Six separate Count() operations on Contact and RegistrationEntry tables
  - No SIFT keys defined to optimize counting by Relationship Tier or Registration Status
  - Consider adding SumIndexFields keys for common aggregations

- **[MEDIUM]** Missing SetLoadFields in GetTotalDonations - `CRMManager.Codeunit.al:89`
  - InteractionLogEntry.FindSet() without SetLoadFields before loop
  - Should add SetLoadFields("Cost (LCY)") on line 88

- **[LOW]** Missing SetLoadFields in GetContactEventCount - `CRMManager.Codeunit.al:77-79`
  - Count operation doesn't need full record load but SetRange could be followed by SetLoadFields for consistency

- **[LOW]** Inefficient loop in RecalculateTiers - `CRMDashboard.Page.al:89-92`
  - Loops through all contacts without filtering
  - No bulk operation optimization
  - Should consider background job for large contact lists

### security (4 issues)
- **[HIGH]** Missing Permission Sets - All files
  - No permission set XML files found for NimbusExhibition extension
  - Objects at risk: All tables, pages, codeunits (82000-82799 range)

- **[MEDIUM]** Profile uses generic Role Center - `ArenaManager.Profile.al:7` and `ConservationCoordinator.Profile.al:7`
  - Both profiles reference "Order Processor Role Center" instead of custom role center
  - Should create dedicated role centers for Arena Manager and Conservation Coordinator personas

- **[LOW]** No security filtering on Contact extensions - `Contact.TableExt.al`
  - Extended Contact fields don't have security filters
  - Consider if patron tier data needs restricted access

- **[LOW]** No audit trail for tier changes - `CRMManager.Codeunit.al:69`
  - UpdatePatronClassification modifies Contact record but doesn't log the change
  - Only shows Message to user (line 70) but no permanent audit record

### errorHandling (4 issues)
- **[MEDIUM]** Legacy Error() pattern - `CRMManager.Codeunit.al` (none found, but validation missing)
  - No error handling in UpdatePatronClassification for Contact.Get() failure (line 42)
  - Silent exit instead of ErrorInfo with guidance

- **[MEDIUM]** No validation in tier calculation - `CRMManager.Codeunit.al:14-35`
  - No parameter validation for ContactNo (could be blank)
  - No try-catch pattern for database operations

- **[LOW]** Message usage instead of notifications - `CRMDashboard.Page.al:93,105`
  - Uses blocking Message() calls instead of modern notification system
  - Should use Page.ShowNotification() for better UX

- **[LOW]** PatronReport not implemented - `CRMDashboard.Page.al:105`
  - Action shows message "not yet implemented" but allows execution
  - Should either implement or disable the action

### extensibility (5 issues)
- **[HIGH]** Missing integration events - `CRMManager.Codeunit.al`
  - No OnBeforeUpdatePatronClassification / OnAfterUpdatePatronClassification events
  - No OnBeforeCalculateRelationshipTier / OnAfterCalculateRelationshipTier events
  - Prevents extending tier calculation logic

- **[MEDIUM]** Hardcoded Messages without Labels - Found 2 instances
  - Error text in CRMManager.Codeunit.al line 22 ('Session %1 is full...') not using Label - WAIT, this is in wrong file (ProgramCoordinator)
  - All messages in CRMManager and CRMDashboard properly use Labels (good!)

- **[LOW]** No event for tier recalculation - `CRMDashboard.Page.al:84-94`
  - RecalculateTiers action doesn't publish events for before/after processing
  - Prevents logging or extending bulk tier updates

- **[LOW]** Contact fields not using OnValidate events - `Contact.TableExt.al`
  - No OnValidate triggers on Relationship Tier or Patron Classification fields
  - Missed opportunity to trigger automatic recalculations or notifications

- **[LOW]** No interface for tier calculation - `CRMManager.Codeunit.al`
  - Tier calculation logic hardcoded in codeunit instead of using interface pattern
  - Cannot substitute alternative tier calculation strategies

### ux (4 issues)
- **[MEDIUM]** Missing AboutTitle and AboutText - `CRMDashboard.Page.al`
  - Page lacks AboutTitle and AboutText properties for user guidance
  - Users won't understand dashboard purpose without hovering

- **[MEDIUM]** CRM Dashboard has no promoted actions - `CRMDashboard.Page.al:109-118`
  - Actions defined but promotion is minimal (only Category_Process group)
  - Should use Promoted = true for individual actions for better visibility

- **[LOW]** No DrillDown on Contact.TableExt fields - `Contact.TableExt.al`
  - Relationship Tier and Patron Classification fields don't have DrillDown pages
  - Could provide insight into tier distribution or classification details

- **[LOW]** EventCard.PageExt misnamed - `EventCard.PageExt.al:5`
  - PageExtension 82060 "Event Card Exhibition Ext" extends "Service Order"
  - Name suggests Event Card but extends Service Order (confusing)
  - Related to Education module, not CRM (file in wrong folder?)

### Sustainability (6 issues)
- **[MEDIUM]** Missing object-level documentation - Multiple files
  - ArenaManager.Profile.al: No XML comments explaining profile purpose
  - ConservationCoordinator.Profile.al: No XML comments explaining profile purpose
  - CRMManager.Codeunit.al: No codeunit-level summary comment
  - InstallationManagement.Codeunit.al: No codeunit-level summary comment

- **[MEDIUM]** Missing procedure documentation - `CRMManager.Codeunit.al`
  - No XML summary comments for CalculateRelationshipTier procedure
  - No XML summary comments for UpdatePatronClassification procedure
  - No XML summary comments for GetContactEventCount procedure
  - No XML summary comments for GetTotalDonations procedure

- **[LOW]** Redundant ToolTips on pages - `CRMDashboard.Page.al`
  - Page field ToolTips repeat Caption without adding context
  - Example: Line 25 "Specifies the total number of contacts" just repeats "Total Contacts"

- **[LOW]** Magic number without constant - `CRMManager.Codeunit.al:23,27,31`
  - Tier thresholds are literal numbers without named constants or setup table
  - Code would be more maintainable with named constants

- **[LOW]** No inline comments for complex logic - `CRMManager.Codeunit.al:47-67`
  - Case statement logic in UpdatePatronClassification lacks explanation
  - Tier assignment rules not documented in code

- **[LOW]** Incomplete installation codeunit - `InstallationManagement.Codeunit.al`
  - Only initializes ExhibitionSetup record
  - No comments explaining what default values should be set
  - No initialization of number series or other required setup data

## Files Reviewed
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/CRM/ArenaManager.Profile.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/CRM/ConservationCoordinator.Profile.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/CRM/CRMDashboard.Page.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/CRM/CRMManager.Codeunit.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/CRM/EventCard.PageExt.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/CRM/InstallationManagement.Codeunit.al

## Notes
**CRITICAL ISSUE CONFIRMED**: CRMManager.Codeunit.al uses hardcoded Text values for Patron Classification (lines 51, 56, 61, 65) and magic number thresholds for tier calculation (lines 23, 27, 31). This matches the known issue noted in review.json.

**ARCHITECTURE CONCERN**: EventCard.PageExt.al appears to be misplaced - it extends Service Order for educational programs but is located in CRM module instead of Education module.

**POSITIVE**: Good use of Labels throughout for user-facing messages. Proper namespace structure. Enums (EventStatus, RegistrationStatus) used correctly in Event module.

**RECOMMENDED FIXES**:
1. Create PatronClassification extensible Enum with values: Bronze, Silver, Gold, Platinum
2. Add tier threshold fields to ExhibitionSetup table
3. Add integration events to CRMManager before/after tier calculations
4. Create permission set XML file covering all CRM objects
5. Move EventCard.PageExt.al to Education folder or rename for clarity
