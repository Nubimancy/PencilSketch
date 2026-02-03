# NimbusCoreFoundation - Communication Review
**Date**: 2026-02-01
**File Count**: 4
**Status**: completed

## Summary
- Total Issues: 82
- High Severity: 21
- Medium Severity: 25
- Low Severity: 36

## Findings by Category

### naming (17 issues)

#### **[HIGH]** Object names with spaces - Multiple files
All 4 object definitions use quoted names with spaces instead of PascalCase:
- [CommunicationLog.Page.al:3](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L3) - `page 80051 "Communication Log"` should be `page 80051 CommunicationLog`
- [CommunicationManager.Codeunit.al:3](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L3) - `codeunit 80050 "Communication Manager"` should be `codeunit 80050 CommunicationManager`
- [CommunicationProtocol.Table.al:3](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L3) - `table 80052 "Communication Protocol"` should be `table 80052 CommunicationProtocol`
- [InteractionLogEntry.TableExt.al:3](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al#L3) - `tableextension 80010 "Interaction Log Entry Ext"` should be `tableextension 80010 InteractionLogEntryExt`

#### **[MEDIUM]** Field names with spaces and missing NIM prefix - Multiple files
CommunicationProtocol.Table.al (5 fields):
- [CommunicationProtocol.Table.al:20](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L20) - `"Protocol Type"` should be `ProtocolType`
- [CommunicationProtocol.Table.al:27](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L27) - `"Max Distance (km)"` should be `MaxDistanceKm`
- [CommunicationProtocol.Table.al:33](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L33) - `"Reliability Pct"` should be `ReliabilityPct`
- [CommunicationProtocol.Table.al:40](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L40) - `"Cost Per Message"` should be `CostPerMessage`
- [CommunicationProtocol.Table.al:10](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L10) - `"Code"` (reserved word) - consider renaming to `ProtocolCode`

InteractionLogEntry.TableExt.al (4 fields missing NIM prefix):
- [InteractionLogEntry.TableExt.al:7](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al#L7) - `"Source Realm Code"` should be `NIMSourceRealmCode`
- [InteractionLogEntry.TableExt.al:14](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al#L14) - `"Destination Realm Code"` should be `NIMDestinationRealmCode`
- [InteractionLogEntry.TableExt.al:21](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al#L21) - `"Protocol Code"` should be `NIMProtocolCode`
- [InteractionLogEntry.TableExt.al:28](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al#L28) - `"Cross Business"` should be `NIMCrossBusiness`

#### **[LOW]** Namespace pattern mismatch - All files
All files use namespace `Nubimancy.CoreFoundation.Communication` instead of expected `Nimbus.CoreFoundation.Communication` pattern.

### dataModel (2 issues)

#### **[HIGH]** Protocol Type should be Extensible Enum - `CommunicationProtocol.Table.al:20`
- Field uses Option instead of extensible Enum, preventing other modules from adding new protocol types
- Inconsistent with project pattern of using extensible enums throughout codebase
- Recommended: Create `ProtocolType.Enum.al` with `Extensible = true`

#### **[MEDIUM]** Missing Communication Setup Table
- No setup table exists for default protocol, logging preferences, archival policies
- [CommunicationManager.Codeunit.al:39](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L39) - Returns empty string when no protocol found; should use setup-defined fallback
- Recommended: Create `CommunicationSetup.Table.al` following pattern in `GeneralSetup.Table.al`

#### **[MEDIUM]** Questionable Table Relations - `InteractionLogEntry.TableExt.al`
- [InteractionLogEntry.TableExt.al:11](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al#L11) and [:18](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al#L18) - Realm codes relate to `Country/Region` instead of potential `Realm` table
- Verify if Realm table exists in Geographic module; if yes, update relations

### businessLogic (0 issues)
No magic numbers or hardcoded business logic thresholds found.

### performance (9 issues)

#### **[HIGH]** Missing SetLoadFields - `CommunicationManager.Codeunit.al`
- [CommunicationManager.Codeunit.al:12](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L12) - `InteractionLogEntry.FindLast()` without SetLoadFields (only needs "Entry No.")
- [CommunicationManager.Codeunit.al:37](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L37) - `CommunicationProtocol.FindLast()` without SetLoadFields (only needs "Code")

#### **[HIGH]** Missing key for Reliability Pct sorting - `CommunicationProtocol.Table.al`
- [CommunicationManager.Codeunit.al:36](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L36) - SetCurrentKey("Reliability Pct") used but no such key exists in [CommunicationProtocol.Table.al:54-60](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L54-L60)
- Causes O(n log n) sorting on each call instead of indexed access
- Recommended: Add key `key(ReliabilitySort; Active, "Max Distance (km)", "Reliability Pct") { }`

#### **[HIGH]** Missing keys for custom fields - `InteractionLogEntry.TableExt.al`
- No keys defined for new filterable fields (Source Realm Code, Destination Realm Code, Protocol Code, Cross Business)
- Filtering on Communication Log page will perform full table scans
- Recommended: Add composite keys with Date for common query patterns

#### **[MEDIUM]** Missing telemetry - `CommunicationManager.Codeunit.al`
- [CommunicationManager.Codeunit.al:6-27](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L6-L27) - LogMessage procedure lacks telemetry for monitoring communication patterns
- [CommunicationManager.Codeunit.al:30-40](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L30-L40) - GetBestProtocol lacks telemetry when no protocol found

#### **[LOW]** Missing SIFT indexes for reporting
- CommunicationProtocol.Table.al and InteractionLogEntry.TableExt.al lack SumIndexFields for potential aggregation queries

### security (9 issues)

#### **[HIGH]** Missing permission sets for entire module
- No PermissionSet.al files exist for NimbusCoreFoundation extension
- Objects need controlled access: Table 80052, Page 80051, Codeunit 80050, TableExtension 80010

#### **[HIGH]** Missing DataClassification on table fields - `CommunicationProtocol.Table.al`
Table has `DataClassification = CustomerContent` at table level (line 6) but requires explicit field-level classification:
- [CommunicationProtocol.Table.al:10](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L10) - Field "Code" missing DataClassification
- [CommunicationProtocol.Table.al:15](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L15) - Field "Description" missing DataClassification
- [CommunicationProtocol.Table.al:20](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L20) - Field "Protocol Type" missing DataClassification
- [CommunicationProtocol.Table.al:27](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L27) - Field "Max Distance (km)" missing DataClassification
- [CommunicationProtocol.Table.al:33](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L33) - Field "Reliability Pct" missing DataClassification
- [CommunicationProtocol.Table.al:40](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L40) - Field "Cost Per Message" missing DataClassification
- [CommunicationProtocol.Table.al:46](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al#L46) - Field "Active" missing DataClassification

#### **[MEDIUM]** Potential data exposure - `CommunicationLog.Page.al`
- [CommunicationLog.Page.al:9](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L9) - Page displays all interaction logs without filtering
- [CommunicationLog.Page.al:11](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L11) - UsageCategory = History makes page searchable
- Recommended: Implement record-level security filtering based on user permissions

#### **[MEDIUM]** Missing input validation - `CommunicationManager.Codeunit.al`
- [CommunicationManager.Codeunit.al:6-7](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L6-L7) - No validation that ContactNo, realm codes, or ProtocolCode exist
- [CommunicationManager.Codeunit.al:30](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L30) - No validation that Distance parameter is reasonable

#### **[LOW]** Concurrency issue in entry number generation
- [CommunicationManager.Codeunit.al:11-15](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L11-L15) - Manual entry number generation pattern susceptible to race conditions
- Recommended: Use standard Interaction Log Entry number series

### errorHandling (15 issues)

#### **[HIGH]** Missing validation logic - `CommunicationManager.Codeunit.al:6-26`
LogMessage procedure lacks 8+ validation checks:
- No validation for required parameters (ContactNo, SourceRealmCode, DestRealmCode, ProtocolCode)
- No check if ContactNo exists in Contact table
- No validation that realm codes are valid
- No verification that ProtocolCode exists
- No validation that MessageDescription is not empty
- No error messages with Labels

#### **[MEDIUM]** Missing error handling in GetBestProtocol - `CommunicationManager.Codeunit.al:30-40`
- [CommunicationManager.Codeunit.al:39](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L39) - Returns empty string when no protocol found instead of error
- No suggested actions for user (e.g., "Create an active protocol")

#### **[MEDIUM]** Missing OnDelete trigger - `CommunicationProtocol.Table.al`
- No check if protocol is referenced in Interaction Log Entry records
- Deleting active protocol could orphan communication logs
- Recommended: Add OnDelete trigger with error and suggested action

#### **[MEDIUM]** Missing field validation triggers - `InteractionLogEntry.TableExt.al`
3 missing OnValidate triggers:
- No validation that Source and Destination realms are different
- Protocol Code doesn't check if protocol is Active
- No cross-realm business logic validation when "Cross Business" = true

#### **[MEDIUM]** Missing field validation triggers - `CommunicationProtocol.Table.al`
4 missing OnValidate triggers:
- "Max Distance (km)" - should warn if unusually large
- "Reliability Pct" - should warn if < 50%
- "Cost Per Message" - should validate reasonable ranges
- "Code" - no format validation

#### **[CRITICAL]** No ErrorInfo pattern usage
- Zero instances of modern ErrorInfo pattern across all files
- All error messages should use ErrorInfo with Title, Message (Labels), DetailedMessage, and AddAction()

#### **[CRITICAL]** No Label variables defined
- No Labels defined in any Communication module files
- All error/user-facing messages should use Labels for translation support

### extensibility (6 issues)

#### **[CRITICAL]** Protocol Type should be Extensible Enum - `CommunicationProtocol.Table.al:20-26`
- Option field cannot be extended by other modules
- Prevents adding new protocol types (Telepathic, Elemental, Dimensional, etc.)
- Same issue as in dataModel category

#### **[CRITICAL]** Missing event publishers in LogMessage - `CommunicationManager.Codeunit.al:6-27`
- No `OnBeforeLogMessage` event for validation/modification
- No `OnAfterLogMessage` event for post-processing
- Extensions cannot add custom validation or side effects

#### **[CRITICAL]** Missing event publishers in GetBestProtocol - `CommunicationManager.Codeunit.al:30-40`
- No `OnBeforeGetBestProtocol` event for custom selection logic
- No `OnAfterGetBestProtocol` event for override capability
- No `OnGetBestProtocolNotFound` event for fallback logic

#### **[HIGH]** Missing interface for protocol selection strategy - `CommunicationManager.Codeunit.al:30-40`
- Hard-coded protocol selection logic (by reliability)
- Should use interface-based strategy pattern
- Recommended: Create `IProtocolSelector` interface for different selection algorithms (cost, distance, custom rules)

#### **[HIGH]** Hard-coded empty string return - `CommunicationManager.Codeunit.al:39`
- Returns `''` when no protocol found without extensibility event
- No way for extensions to provide fallback protocols

### ux (6 issues)

#### **[CRITICAL]** Missing FactBoxes area - `CommunicationLog.Page.al`
- No FactBoxes area defined (should include Notes systempart at minimum)
- Other list pages in codebase (CityList, CommerceRuleList) include Notes FactBox

#### **[CRITICAL]** Missing List and Card pages for Communication Protocol table
- CommunicationProtocol.Table.al has no associated UI pages
- Users cannot view or manage protocols through UI
- Recommended: Create CommunicationProtocolList.Page.al and CommunicationProtocolCard.Page.al

#### **[HIGH]** Missing AboutTitle/AboutText - `CommunicationLog.Page.al`
- No contextual help about page purpose
- Business Central UX best practice for UsageCategory pages

#### **[MEDIUM]** No actions or promoted actions - `CommunicationLog.Page.al`
- No actions area defined
- No quick actions for common operations (export, filter by realm/protocol/date)

#### **[MEDIUM]** No field promotion - `CommunicationLog.Page.al:19-58`
- All fields have equal visual weight
- Key fields (Date, Contact No., Description) should have `Importance = Promoted`

#### **[LOW]** Generic tooltips - `CommunicationLog.Page.al`
- Some tooltips too generic (e.g., "Specifies the entry number")
- Should provide context-specific information

### Sustainability (18 issues)

#### **[MEDIUM]** Redundant tooltips on page - `CommunicationLog.Page.al`
8 redundant tooltips that simply restate field captions with "Specifies" added:
- [CommunicationLog.Page.al:22](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L22) - "Specifies the entry number" for Entry No.
- [CommunicationLog.Page.al:27](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L27) - "Specifies the date" for Date
- [CommunicationLog.Page.al:32](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L32) - "Specifies the contact" for Contact No.
- [CommunicationLog.Page.al:37](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L37) - "Specifies the message description" for Description
- [CommunicationLog.Page.al:42](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L42) - "Specifies the source realm" for Source Realm Code
- [CommunicationLog.Page.al:47](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L47) - "Specifies the destination realm" for Destination Realm Code
- [CommunicationLog.Page.al:52](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L52) - "Specifies the protocol used" for Protocol Code
- [CommunicationLog.Page.al:57](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al#L57) - "Specifies if cross-business" for Cross Business
- Recommended: Remove or enhance with page-specific context

#### **[MEDIUM]** Missing code comments - `CommunicationManager.Codeunit.al`
2 sections of complex logic lack explanatory comments:
- [CommunicationManager.Codeunit.al:11-15](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L11-L15) - Entry number generation with LockTable() needs explanation
- [CommunicationManager.Codeunit.al:34-37](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L34-L37) - Protocol selection algorithm needs documentation explaining why FindLast() after SetCurrentKey()

#### **[MEDIUM]** Missing XML documentation on parameters - `CommunicationManager.Codeunit.al`
2 procedures lack parameter/return value documentation:
- [CommunicationManager.Codeunit.al:6](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L6) - LogMessage needs `<param>` tags for 6 parameters
- [CommunicationManager.Codeunit.al:30](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al#L30) - GetBestProtocol needs `<param>` and `<returns>` tags

#### **[LOW]** Missing tooltip - `CommunicationProtocol.Table.al:12`
- Field "Code" has no tooltip
- Should explain: "Specifies the unique identifier for the communication protocol"

## Files Reviewed
- [CommunicationLog.Page.al](../NimbusCoreFoundation/src/Communication/CommunicationLog.Page.al)
- [CommunicationManager.Codeunit.al](../NimbusCoreFoundation/src/Communication/CommunicationManager.Codeunit.al)
- [CommunicationProtocol.Table.al](../NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al)
- [InteractionLogEntry.TableExt.al](../NimbusCoreFoundation/src/Communication/InteractionLogEntry.TableExt.al)

## Notes
Communication module follows traditional Business Central naming (quoted names with spaces) rather than modern PascalCase naming. Lacks modern error handling patterns (ErrorInfo, Labels), extensibility events, and comprehensive validation. Performance issues primarily around missing SetLoadFields and keys. Security concerns with missing permission sets and data classification. UX needs FactBoxes and dedicated protocol management pages.

## Priority Actions
1. **Immediate**: Add DataClassification to all 7 fields in CommunicationProtocol.Table.al
2. **Immediate**: Create permission sets for module objects
3. **High**: Convert Protocol Type Option to extensible Enum
4. **High**: Add SetLoadFields before FindLast calls (2 instances)
5. **High**: Add missing keys for Reliability Pct sorting and extension fields
6. **High**: Add event publishers (OnBefore/OnAfter) to both codeunit procedures
7. **Medium**: Create Communication Protocol List and Card pages
8. **Medium**: Add FactBoxes to Communication Log page
9. **Medium**: Add comprehensive validation with ErrorInfo and Labels
10. **Low**: Fix all naming violations (remove spaces, add NIM prefixes)
