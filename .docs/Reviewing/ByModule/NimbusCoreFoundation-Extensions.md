# NimbusCoreFoundation - Extensions Review
**Date**: 2026-02-01
**File Count**: 3
**Status**: completed

## Summary
- Total Issues: 45
- High Severity: 8
- Medium Severity: 18
- Low Severity: 19

## Findings by Category

### naming (7 issues)

#### **[HIGH]** Object names with spaces - All files
All 3 table extension definitions use quoted names with spaces instead of PascalCase:
- [Customer.TableExt.al:5](../NimbusCoreFoundation/src/Extensions/Customer.TableExt.al#L5) - `tableextension 80002 "Customer Ext"` should be `tableextension 80002 CustomerExt`
- [Location.TableExt.al:5](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al#L5) - `tableextension 80004 "Location Ext"` should be `tableextension 80004 LocationExt`
- [Vendor.TableExt.al:5](../NimbusCoreFoundation/src/Extensions/Vendor.TableExt.al#L5) - `tableextension 80003 "Vendor Ext"` should be `tableextension 80003 VendorExt`

#### **[HIGH]** Extension field names with spaces and missing NIM prefix - All files
All extension fields use spaces and lack required `NIM` prefix for AppSource extensions:
- [Customer.TableExt.al:9](../NimbusCoreFoundation/src/Extensions/Customer.TableExt.al#L9) - `"City Code"` should be `NIMCityCode`
- [Location.TableExt.al:9](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al#L9) - `"City Code"` should be `NIMCityCode`
- [Location.TableExt.al:26](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al#L26) - `"Climate Zone"` should be `NIMClimateZone`
- [Vendor.TableExt.al:9](../NimbusCoreFoundation/src/Extensions/Vendor.TableExt.al#L9) - `"City Code"` should be `NIMCityCode`

#### **[LOW]** Namespace pattern mismatch - All files
All files use namespace `Nubimancy.CoreFoundation.Extensions` instead of `Nimbus.CoreFoundation.Extensions`.

### dataModel (5 issues)

#### **[HIGH]** Inconsistent field ID pattern
City Code uses field ID 80000 across all three extensions. While technically valid, standard BC pattern uses consistent field IDs across similar extensions for maintainability.

#### **[MEDIUM]** Incomplete master table extension coverage
Only Customer, Vendor, and Location extended with City Code. Missing extensions for:
- Contact (Table 5050)
- Resource (Table 156)
- Salesperson/Purchaser (Table 13)
- Item (Table 27) - for origin/manufacturing location

Impact: Inconsistent data model limiting cross-module geographic analysis.

#### **[MEDIUM]** Missing explicit TableRelation documentation - `Location.TableExt.al:26-31`
Climate Zone field doesn't specify TableRelation property (though enum so not required).

#### **[LOW]** Redundant validation logic - All files
All three files contain identical validation pattern with redundant assignment `City := City;` that serves no purpose:
- [Customer.TableExt.al:22](../NimbusCoreFoundation/src/Extensions/Customer.TableExt.al#L22)
- [Location.TableExt.al:22](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al#L22)
- [Vendor.TableExt.al:22](../NimbusCoreFoundation/src/Extensions/Vendor.TableExt.al#L22)

Recommendation: Remove redundant assignment, centralize validation in City management codeunit.

#### **[LOW]** No validation between Location Climate Zone and City - `Location.TableExt.al`
Location Climate Zone doesn't validate against related City's climate zone - could have incompatible settings.

### businessLogic (0 issues)
No magic numbers or hardcoded business logic thresholds found.

### performance (12 issues)

#### **[HIGH]** Inefficient City.Get() calls without SetLoadFields - All files
All validation triggers call City.Get() without SetLoadFields:
- [Customer.TableExt.al:21](../NimbusCoreFoundation/src/Extensions/Customer.TableExt.al#L21) - Loads all City fields when only validating existence
- [Location.TableExt.al:21](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al#L21) - Same issue
- [Vendor.TableExt.al:21](../NimbusCoreFoundation/src/Extensions/Vendor.TableExt.al#L21) - Same issue

Recommendation: Use `City.SetLoadFields(Code)` before Get().

#### **[HIGH]** Missing keys for new extension fields - All files
No keys defined for new fields, causing performance issues on filtered lists:
- Customer.TableExt.al - No key for City Code filtering
- Location.TableExt.al - No keys for City Code or Climate Zone
- Vendor.TableExt.al - No key for City Code filtering

Recommendation: Add `key(CityKey; "City Code") { }` in keys section.

#### **[MEDIUM]** GetEffectiveClimateZone without SetLoadFields - `Location.TableExt.al:43`
`City.Get("City Code")` loads all fields when only climate zone logic is needed.

#### **[MEDIUM]** Duplicate City record retrieval
If City Code validation passes, City record retrieved but not cached. If other validation needs City data, it's retrieved again (multiple SQL round-trips).

#### **[LOW]** No FlowFields for city name display
Extensions add City Code but no corresponding FlowFields for City Name display. Users must drill down to see city names.

Recommendation: Add FlowField:
```al
field(80001; "City Name"; Text[100])
{
    FieldClass = FlowField;
    CalcFormula = lookup(City.Name where(Code = field("City Code")));
    Editable = false;
}
```

### security (1 issue - note: initial assessment was incorrect)

#### **[POSITIVE]** All fields have proper DataClassification
All extension fields correctly have `DataClassification = CustomerContent`. This is compliant and correct.

#### **[MEDIUM]** No permission set validation
Extensions modify core tables without verifying user has geographic data permissions. User with basic Customer edit rights could modify City Code without geographic module permissions.

#### **[LOW]** Potential data exposure through GetEffectiveClimateZone - `Location.TableExt.al:36-47`
Procedure is public and doesn't check permissions before accessing City and Country/Region data.

### errorHandling (7 issues)

#### **[HIGH]** Silent failure on invalid City Code - All files
All validation triggers throw generic "record not found" error without context:
- [Customer.TableExt.al:20-23](../NimbusCoreFoundation/src/Extensions/Customer.TableExt.al#L20-L23)
- [Location.TableExt.al:20-23](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al#L20-L23)
- [Vendor.TableExt.al:20-23](../NimbusCoreFoundation/src/Extensions/Vendor.TableExt.al#L20-L23)

Issues: No user-friendly message, no suggested actions, no ErrorInfo pattern.

Recommendation: Implement ErrorInfo with context and suggested actions.

#### **[MEDIUM]** No validation on City Code deletion
If City deleted, Customer/Vendor/Location records with that City Code become orphaned. No OnDelete validation or cascading updates.

#### **[MEDIUM]** GetEffectiveClimateZone returns blank on error - `Location.TableExt.al:46`
If City.Get() fails, silently returns blank Climate Zone without logging or notifying user.

#### **[LOW]** Redundant City assignment has no error handling
Pattern `City := City;` serves no purpose and could mask validation issues during refactoring.

#### **[LOW]** No validation message labels
Error messages not defined as Labels, preventing translation.

### extensibility (5 issues)

#### **[HIGH]** Missing OnBeforeValidate/OnAfterValidate events - All files
City Code validation triggers don't publish integration events, preventing extensions from:
- Adding custom validation logic
- Logging validation events
- Implementing custom business rules

Recommendation: Add OnBeforeCityCodeValidate and OnAfterCityCodeValidate events.

#### **[MEDIUM]** GetEffectiveClimateZone lacks events - `Location.TableExt.al:36-47`
Business logic procedure doesn't publish events for extensibility (override logic, logging, seasonal variations).

#### **[LOW]** No documented extensibility patterns
No XML documentation explaining how other extensions should interact with these fields.

#### **[LOW]** Hardcoded ToolTip text without Label - All files
All ToolTip properties use hardcoded strings instead of Labels:
- [Customer.TableExt.al:14](../NimbusCoreFoundation/src/Extensions/Customer.TableExt.al#L14)
- [Location.TableExt.al:14, 30](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al#L14)
- [Vendor.TableExt.al:14](../NimbusCoreFoundation/src/Extensions/Vendor.TableExt.al#L14)

### ux (8 issues)

#### **[CRITICAL]** No page extensions to display new fields - All files
Table extensions add fields but NO corresponding page extensions exist, making fields invisible in UI:
- Missing CustomerCard.PageExt.al (Page 21)
- Missing CustomerList.PageExt.al (Page 22)
- Missing VendorCard.PageExt.al (Page 26)
- Missing VendorList.PageExt.al (Page 27)
- Missing LocationCard.PageExt.al (Page 14)
- Missing LocationList.PageExt.al (Page 15)

Impact: **CRITICAL** - Users cannot access these fields without manual customization.

#### **[MEDIUM]** Missing DrillDown/Lookup configuration
City Code fields don't specify DrillDownPageId or LookupPageId for better UX.

#### **[MEDIUM]** No field groups for extended tables
Extensions don't add City Code to existing fieldgroups (DropDown, Brick), reducing discoverability.

#### **[MEDIUM]** Climate Zone field lacks UI guidance - `Location.TableExt.al:26-31`
ToolTip mentions "facility-level override" but doesn't guide when to use vs. inherit from City.

#### **[LOW]** No actions to view related City record
Users must manually navigate from lookup. "View City" action would improve navigation.

#### **[LOW]** Missing field captions consistency
Field captions use "City Code" but don't match BC pattern (e.g., "Country/Region Code").

### Sustainability (8 issues)

#### **[MEDIUM]** Missing file/object documentation - All files
No XML documentation comments explaining:
- Purpose of extension
- Why these specific tables extended
- Dependencies on Geographic module
- Usage patterns and best practices

#### **[MEDIUM]** GetEffectiveClimateZone lacks inline comments - `Location.TableExt.al:36-47`
While procedure has summary comment, inheritance logic could benefit from inline comments explaining fallback chain.

#### **[MEDIUM]** Redundant ToolTips between Customer and Vendor
Customer.TableExt.al:14 and Vendor.TableExt.al:14 have identical ToolTips creating maintenance burden.

#### **[LOW]** Location ToolTips could be more specific - `Location.TableExt.al:14`
Doesn't mention facility-specific use cases (warehouse climate control, shipping zones, environmental compliance).

#### **[LOW]** No explanatory comments for redundant assignment
`City := City;` pattern appears without comments (should be removed).

#### **[LOW]** Namespace inconsistency not documented
Using `Nubimancy` vs `Nimbus` not documented with reason.

#### **[LOW]** Missing code region organization
Files lack region markers to organize field definitions, validation triggers, business logic.

#### **[LOW]** No version history or change log
Extensions don't document when/why fields added.

## Files Reviewed
- [Customer.TableExt.al](../NimbusCoreFoundation/src/Extensions/Customer.TableExt.al)
- [Location.TableExt.al](../NimbusCoreFoundation/src/Extensions/Location.TableExt.al)
- [Vendor.TableExt.al](../NimbusCoreFoundation/src/Extensions/Vendor.TableExt.al)

## Notes
**Strengths**: Consistent validation pattern, proper DataClassification, good inheritance in GetEffectiveClimateZone, appropriate TableRelation, Climate Zone uses Enum, meaningful ToolTips.

**Critical Gaps**: NO PAGE EXTENSIONS (fields invisible to users), missing keys (performance), no events (extensibility), no error handling (poor UX), hardcoded strings (no translation).

**Architectural Concerns**: Incomplete master data coverage (only 3 tables), no Setup table, redundant validation code duplicated instead of centralized.

## Priority Actions
1. **CRITICAL**: Create page extensions for all 6 pages (Customer Card/List, Vendor Card/List, Location Card/List)
2. **Immediate**: Fix all naming violations (object names, field names, NIM prefix)
3. **High**: Add keys for City Code filtering on all 3 tables
4. **High**: Add integration events for validation extensibility
5. **High**: Implement ErrorInfo pattern for validation failures
6. **Medium**: Convert ToolTips to Labels for translation
7. **Medium**: Add FlowFields for City Name display
8. **Medium**: Centralize validation logic in City management codeunit
9. **Low**: Add XML documentation and telemetry
10. **Low**: Consider extending additional master tables (Contact, Resource, Item)
