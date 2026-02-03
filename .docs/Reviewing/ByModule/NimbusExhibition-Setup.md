# NimbusExhibition - Setup Review
**Date**: 2026-02-02
**File Count**: 2
**Status**: completed

## Summary
- Total Issues: 18
- High Severity: 2
- Medium Severity: 9
- Low Severity: 7

## Findings by Category

### naming (0 issues)
No naming violations found. All objects follow proper naming conventions without spaces.

### dataModel (3 issues)
- **[HIGH]** Default Patron Classification as Text - `ExhibitionSetup.Table.al:78-82`
  - Field 40 is Text[50] instead of Option or Enum reference
  - Inconsistent with need for Patron Classification Enum (identified in CRM review)
  - Should reference PatronClassification Enum once created

- **[MEDIUM]** Missing tier threshold fields - `ExhibitionSetup.Table.al`
  - No fields for Platinum/Gold/Silver tier thresholds (events, donations)
  - CRMManager uses hardcoded values (10 events, 10000 donations for Platinum; etc.)
  - Should add fields: "Platinum Event Threshold", "Platinum Donation Threshold", etc.

- **[LOW]** Number Series fields not validated - `ExhibitionSetup.Table.al:23-42`
  - Fields 11-13 have TableRelation to "No. Series" but no OnValidate
  - No check if number series exists or is properly configured
  - Could reference invalid or inactive number series

### businessLogic (2 issues)
- **[MEDIUM]** Setup initialization incomplete - `ExhibitionSetup.Page.al:97-102`
  - OnOpenPage creates record with blank Primary Key (line 100)
  - No default values set for boolean or numeric fields
  - Compare to InstallationManagement which only creates skeleton record
  - Should initialize: Enable Waitlist Management = true, Auto-Confirm = false, etc.

- **[MEDIUM]** No validation of numeric field relationships - `ExhibitionSetup.Table.al`
  - No validation that Facility Booking Lead Time makes sense with Max Event Duration
  - No validation of Default Registration Fee (could be negative despite MinValue = 0)
  - No cross-field validation logic

### performance (1 issue)
- **[LOW]** Setup page Reset() call - `ExhibitionSetup.Page.al:97`
  - Rec.Reset() called on singleton table
  - Unnecessary for setup table with single record
  - Minor performance impact but inconsistent pattern

### security (4 issues)
- **[HIGH]** Missing Permission Sets - All files
  - No permission set XML files found for NimbusExhibition extension
  - Setup objects need explicit permissions (82000 range)
  - Setup table should be restricted to administrator role

- **[MEDIUM]** No field-level security - `ExhibitionSetup.Table.al`
  - All fields accessible to users with table read permission
  - Number Series fields should be admin-only
  - Default Registration Fee could be sensitive financial data

- **[LOW]** Setup changes not audited - `ExhibitionSetup.Table.al`
  - No audit trail for setup modifications
  - Changes to tier thresholds or defaults not logged
  - Should add ModifiedBy, ModifiedAt fields or use change log

- **[LOW]** InsertAllowed/DeleteAllowed only on page - `ExhibitionSetup.Page.al:10-11`
  - Page prevents insert/delete (good)
  - But table itself allows insert/delete via code
  - Should add OnInsert/OnDelete triggers on table to enforce singleton

### errorHandling (2 issues)
- **[MEDIUM]** No error handling in OnOpenPage - `ExhibitionSetup.Page.al:95-103`
  - If Rec.Get() fails, creates new record
  - If Insert() fails (e.g., permissions), no error message
  - Should use try-catch or check InsertAllowed

- **[LOW]** Silent record creation - `ExhibitionSetup.Page.al:99-101`
  - Creates setup record without user confirmation
  - Could be unexpected behavior
  - Should use ErrorInfo with confirmation dialog

### extensibility (3 issues)
- **[MEDIUM]** No integration events on setup changes - `ExhibitionSetup.Table.al`
  - No OnBeforeModify / OnAfterModify events
  - Extensions cannot react to setup changes (e.g., clear caches, recalculate tiers)
  - Should publish events for critical fields like Enable Waitlist Management

- **[LOW]** Primary Key not explained - `ExhibitionSetup.Table.al:10-14`
  - Field 1 "Primary Key" is Code[10] but always blank
  - Should document that this is singleton pattern
  - Consider using Text[1] to enforce single-character key

- **[LOW]** No validation events - `ExhibitionSetup.Table.al`
  - No OnValidate triggers on any fields
  - Cannot validate number series, location codes, or numeric ranges
  - Missed opportunity for data quality enforcement

### ux (2 issues)
- **[MEDIUM]** Missing AboutTitle and AboutText - `ExhibitionSetup.Page.al`
  - Page lacks AboutTitle/AboutText properties
  - Users won't understand setup purpose or field impacts
  - Should explain that changes affect CRM, Events, Facility modules

- **[LOW]** No actions on setup page - `ExhibitionSetup.Page.al`
  - No actions to validate setup, test number series, or reset to defaults
  - Could add actions: "Validate Configuration", "Test Number Series", "Reset to Defaults"

### Sustainability (1 issue)
- **[LOW]** No object-level XML comments - Both files
  - ExhibitionSetup.Table.al: No table summary comment
  - ExhibitionSetup.Page.al: No page summary comment
  - Should document singleton pattern and module-wide impact

## Files Reviewed
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Setup/ExhibitionSetup.Page.al
- c:/Work/nubi-ado/private/NubimancyPencilSketch/NimbusExhibition/src/Setup/ExhibitionSetup.Table.al

## Notes
**CRITICAL DATA MODEL GAP**: Setup table missing tier threshold fields that CRMManager hardcodes (Platinum: 10 events/10000 donations, Gold: 5 events/5000 donations, Silver: 3 events/1000 donations). This is the root cause of the magic numbers issue in CRM module.

**ARCHITECTURE CONCERN**: Default Patron Classification is Text instead of Enum reference. Once PatronClassification Enum is created for CRM module, this field should be updated to reference it.

**POSITIVE**:
1. Clean setup table structure with logical grouping (Number Series, Registration, Facility, Patron)
2. Proper use of MinValue on numeric fields
3. InsertAllowed/DeleteAllowed = false on page (good singleton pattern enforcement)

**CRITICAL ISSUES**:
1. Missing tier threshold fields (root cause of CRM magic numbers)
2. Default Patron Classification as Text instead of Enum
3. Missing permission sets

**RECOMMENDED FIXES**:
1. **URGENT**: Add tier threshold fields:
   - Field 50: "Platinum Event Threshold" (Integer, Default = 10)
   - Field 51: "Platinum Donation Threshold" (Decimal, Default = 10000)
   - Field 52: "Gold Event Threshold" (Integer, Default = 5)
   - Field 53: "Gold Donation Threshold" (Decimal, Default = 5000)
   - Field 54: "Silver Event Threshold" (Integer, Default = 3)
   - Field 55: "Silver Donation Threshold" (Decimal, Default = 1000)
2. Convert Default Patron Classification to Enum once PatronClassification Enum is created
3. Add OnBeforeModify/OnAfterModify integration events
4. Add OnValidate triggers for Number Series fields
5. Add default value initialization in OnOpenPage or InstallationManagement
6. Add XML summary comments explaining singleton pattern and module-wide impact
7. Create permission set XML file with admin-only access to Setup
8. Add actions: Validate Configuration, Test Number Series, Reset to Defaults
9. Add AboutTitle and AboutText explaining setup impact
10. Add ModifiedBy/ModifiedAt fields or enable change log
11. Add OnInsert/OnDelete triggers on table to enforce singleton pattern
12. Add field-level security for sensitive fields (Number Series, Default Registration Fee)

## Integration with Other Modules
**CRM Module**: Missing tier threshold fields force CRMManager to use hardcoded values. Once fields are added, CRMManager.CalculateRelationshipTier must be refactored to read from ExhibitionSetup.

**Event Module**: Number Series fields (Event Nos., Registration Nos.) should be used in EventHeader and RegistrationEntry table triggers for automatic numbering.

**Facility Module**: Facility Nos. field should be used in FacilityProfile table trigger. Facility Booking Lead Time and Max Event Duration Days should be validated in ResourceBookingManager.

**Overall Impact**: This Setup table is foundational for the entire NimbusExhibition extension. Missing fields and validations cascade to cause hardcoded values and magic numbers in other modules.
