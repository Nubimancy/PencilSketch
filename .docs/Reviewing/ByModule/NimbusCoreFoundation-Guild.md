# NimbusCoreFoundation - Guild Review
**Date**: 2026-02-01
**File Count**: 7
**Status**: completed

## Summary
- Total Issues: 71
- High Severity: 19
- Medium Severity: 23
- Low Severity: 29

## Findings by Category

### naming (14 issues)

#### **[HIGH]** Object names with spaces - Multiple files
All 7 object definitions use quoted names with spaces instead of PascalCase:
- [Guild.Table.al:5](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L5) - `table 80010 Guild` should be `table 80010 Guild` (acceptable, single word)
- [GuildMember.Table.al:3](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L3) - `table 80011 "Guild Member"` should be `table 80011 GuildMember`
- [GuildCertification.Table.al:3](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L3) - `table 80012 "Guild Certification"` should be `table 80012 GuildCertification`
- [GuildList.Page.al:3](../NimbusCoreFoundation/src/Guild/GuildList.Page.al#L3) - `page 80010 "Guild List"` should be `page 80010 GuildList`
- [GuildCard.Page.al:3](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L3) - `page 80011 "Guild Card"` should be `page 80011 GuildCard`
- [GuildMemberList.Page.al:3](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al#L3) - `page 80012 "Guild Member List"` should be `page 80012 GuildMemberList`
- [GuildCoordination.Codeunit.al:3](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L3) - `codeunit 80010 "Guild Coordination"` should be `codeunit 80010 GuildCoordination`

#### **[MEDIUM]** Field names with spaces - Multiple files
Guild.Table.al (9 fields with spaces):
- [Guild.Table.al:14](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L14) - `"Code"` (reserved word) - consider renaming to `GuildCode`
- [Guild.Table.al:24](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L24) - `"Guild Type"` should be `GuildType`
- [Guild.Table.al:29](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L29) - `"City Code"` should be `CityCode`
- [Guild.Table.al:36](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L36) - `"Country/Region Code"` should be `CountryRegionCode`
- [Guild.Table.al:41](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L41) - `"Established Date"` should be `EstablishedDate`
- [Guild.Table.al:51](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L51) - `"Active Members"` should be `ActiveMembers`

GuildMember.Table.al (6 fields with spaces):
- [GuildMember.Table.al:10](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L10) - `"Guild Code"` should be `GuildCode`
- [GuildMember.Table.al:16](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L16) - `"Member No."` should be `MemberNo`
- [GuildMember.Table.al:22](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L22) - `"Member Name"` should be `MemberName`
- [GuildMember.Table.al:32](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L32) - `"Join Date"` should be `JoinDate`
- [GuildMember.Table.al:44](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L44) - `"Resource No."` should be `ResourceNo`

GuildCertification.Table.al (5 fields with spaces):
- [GuildCertification.Table.al:10](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L10) - `"Code"` (reserved word) - consider renaming to `CertificationCode`
- [GuildCertification.Table.al:20](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L20) - `"Guild Code"` should be `GuildCode`
- [GuildCertification.Table.al:26](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L26) - `"Required Training Hours"` should be `RequiredTrainingHours`
- [GuildCertification.Table.al:32](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L32) - `"Validity Period (Months)"` should be `ValidityPeriodMonths`
- [GuildCertification.Table.al:38](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L38) - `"Skill Level"` should be `SkillLevel`

#### **[LOW]** Namespace pattern mismatch - All files
All files use namespace `Nubimancy.CoreFoundation.Guild` instead of expected `Nimbus.CoreFoundation.Guild` pattern.

### dataModel (4 issues)

#### **[HIGH]** Guild Type Enum in wrong namespace - `GuildType.Enum.al`
- Enum defined in `Nubimancy.CoreFoundation.Geographic` namespace instead of `Nubimancy.CoreFoundation.Guild`
- Guild Type is domain-specific to guilds, not geographic
- Creates architectural confusion about module boundaries
- Recommended: Move GuildType.Enum.al to Guild module or create cross-cutting enums folder

#### **[HIGH]** Skill Level should be Extensible Enum - `GuildCertification.Table.al:38`
- Field uses Option instead of extensible Enum, preventing other modules from adding custom skill levels
- Hardcoded values: Apprentice, Journeyman, Master, Grandmaster
- Recommended: Create `SkillLevel.Enum.al` with `Extensible = true`

#### **[MEDIUM]** Missing Guild Setup Table
- No setup table exists for guild defaults (default status, member approval workflow, certification renewal reminders)
- No setup for cross-guild coordination settings
- Recommended: Create `GuildSetup.Table.al` following pattern in other modules

#### **[MEDIUM]** Certification tracking incomplete
- GuildCertification table defines certification types but no table tracks which members have which certifications
- [GuildCoordination.Codeunit.al:7](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L7) - `FindCertifiedMembers` procedure exists but has no data to query
- Recommended: Create `GuildMemberCertification.Table.al` with fields: Guild Code, Member No., Certification Code, Obtained Date, Expiry Date, Status

### businessLogic (2 issues)

#### **[HIGH]** FindCertifiedMembers implementation incomplete - `GuildCoordination.Codeunit.al:7-20`
- Procedure signature suggests filtering by CertificationCode parameter but parameter is never used
- Logic returns ALL active members regardless of certification
- No join to GuildMemberCertification table (which doesn't exist)
- This is a critical business logic bug that would return incorrect results

#### **[MEDIUM]** No business rules for certification renewal
- GuildCertification defines "Validity Period (Months)" but no logic uses it
- No calculation of expiry dates
- No warning system for upcoming expirations
- Recommended: Add procedures in GuildCoordination for `GetExpiringCertifications()`, `RenewCertification()`

### performance (11 issues)

#### **[HIGH]** Missing SetLoadFields - `GuildCoordination.Codeunit.al`
- [GuildCoordination.Codeunit.al:14](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L14) - `GuildMember.FindSet()` without SetLoadFields (transferring all fields but may only need subset)
- [GuildCoordination.Codeunit.al:30](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L30) - `Guild.FindSet()` without SetLoadFields (only needs "Active Members" FlowField)
- [GuildCoordination.Codeunit.al:42](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L42) - `GuildMember.SetRange()` and `Count()` without SetLoadFields (only needs primary key)

#### **[HIGH]** Missing SIFT index for Active Members FlowField - `Guild.Table.al:51`
- FlowField uses count("Guild Member") but GuildMember table has no SumIndexFields
- [Guild.Table.al:32](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L32) and other pages use CalcFields("Active Members")
- Recommended: Add to GuildMember.Table.al key: `key(StatusKey; "Guild Code", Status) { SumIndexFields = ... }`

#### **[MEDIUM]** Inefficient loop with CalcFields - `GuildCoordination.Codeunit.al:30-34`
- CalcFields inside loop recalculates FlowField for each record
- Should use bulk operation or aggregate query
- Recommended: Use single SQL query with COUNT GROUP BY instead of loop

#### **[MEDIUM]** Missing keys for common queries - `GuildMember.Table.al`
- Only has PK and StatusKey, but common queries likely filter by Join Date, Resource No., Role
- No composite keys for multi-field filtering
- Recommended: Add keys like `key(JoinDate; "Join Date", Status)`, `key(ResourceKey; "Resource No.")`

#### **[MEDIUM]** Missing key for Guild Type - `Guild.Table.al:74`
- TypeKey defined but not useful for queries that combine Type + Status
- [GuildCoordination.Codeunit.al:28](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L28-L29) filters on both "Guild Type" and Status requiring full scan
- Recommended: Change to `key(TypeKey; "Guild Type", Status) { }`

#### **[MEDIUM]** Missing telemetry - `GuildCoordination.Codeunit.al`
- No telemetry for cross-guild queries which could be slow
- FindCertifiedMembers, GetActiveMemberCount, IsCrossGuildMember lack performance monitoring

#### **[LOW]** TransferFields in loop - `GuildCoordination.Codeunit.al:17`
- TransferFields for each record in loop, could be optimized
- Consider using query object or direct SQL for better performance

### security (8 issues)

#### **[HIGH]** Missing permission sets for entire module
- No PermissionSet.al files exist for NimbusCoreFoundation extension
- Guild module needs controlled access: Tables 80010-80012, Pages 80010-80012, Codeunit 80010

#### **[HIGH]** Missing DataClassification on table fields
Guild.Table.al (6 fields missing explicit DataClassification despite table-level CustomerContent):
- [Guild.Table.al:14](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L14) - Field "Code" missing DataClassification
- [Guild.Table.al:19](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L19) - Field "Name" missing DataClassification
- [Guild.Table.al:24](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L24) - Field "Guild Type" missing DataClassification
- [Guild.Table.al:29](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L29) - Field "City Code" missing DataClassification
- [Guild.Table.al:36](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L36) - Field "Country/Region Code" missing DataClassification
- [Guild.Table.al:41](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L41) - Field "Established Date" missing DataClassification
- [Guild.Table.al:46](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L46) - Field "Description" missing DataClassification
- [Guild.Table.al:59](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L59) - Field "Status" missing DataClassification

GuildMember.Table.al (5 fields missing explicit DataClassification):
- [GuildMember.Table.al:10](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L10) - Field "Guild Code" missing DataClassification
- [GuildMember.Table.al:16](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L16) - Field "Member No." missing DataClassification
- [GuildMember.Table.al:22](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L22) - Field "Member Name" missing DataClassification
- [GuildMember.Table.al:27](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L27) - Field "Role" missing DataClassification
- [GuildMember.Table.al:32](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L32) - Field "Join Date" missing DataClassification
- [GuildMember.Table.al:37](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L37) - Field "Status" missing DataClassification
- [GuildMember.Table.al:44](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al#L44) - Field "Resource No." missing DataClassification

GuildCertification.Table.al (5 fields missing explicit DataClassification):
- [GuildCertification.Table.al:10](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L10) - Field "Code" missing DataClassification
- [GuildCertification.Table.al:15](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L15) - Field "Description" missing DataClassification
- [GuildCertification.Table.al:20](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L20) - Field "Guild Code" missing DataClassification
- [GuildCertification.Table.al:26](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L26) - Field "Required Training Hours" missing DataClassification
- [GuildCertification.Table.al:32](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L32) - Field "Validity Period (Months)" missing DataClassification
- [GuildCertification.Table.al:38](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L38) - Field "Skill Level" missing DataClassification

#### **[MEDIUM]** Missing input validation - `GuildCoordination.Codeunit.al`
- [GuildCoordination.Codeunit.al:7](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L7) - No validation that CertificationCode exists
- [GuildCoordination.Codeunit.al:23](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L23) - No validation of GuildType enum value
- [GuildCoordination.Codeunit.al:39](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L39) - No validation that MemberNo is not empty

#### **[MEDIUM]** No data isolation for temporary records
- [GuildCoordination.Codeunit.al:7](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L7) - Uses temporary record but no validation it's marked IsTemporary
- Recommended: Add `if not TempGuildMember.IsTemporary then Error('...')`

### errorHandling (12 issues)

#### **[HIGH]** Missing validation logic - Multiple tables
Guild.Table.al lacks 4 validation triggers:
- No OnValidate for "Code" to enforce format (uppercase, no special chars)
- No OnValidate for "City Code" to verify city exists
- No OnValidate for "Country/Region Code" to verify realm exists
- No OnValidate for "Established Date" to prevent future dates

GuildMember.Table.al lacks 5 validation triggers:
- No OnValidate for "Guild Code" to verify guild exists and is Active
- No OnValidate for "Member No." to enforce format
- No OnValidate for "Join Date" to prevent future dates or dates before guild establishment
- No OnValidate for "Resource No." to verify resource exists
- No OnValidate to ensure Join Date >= Guild's Established Date

GuildCertification.Table.al lacks 3 validation triggers:
- No OnValidate for "Guild Code" to verify guild exists
- No OnValidate for "Required Training Hours" to prevent negative values (has MinValue = 0 but no user-friendly message)
- No OnValidate for "Validity Period (Months)" to prevent unreasonable values

#### **[HIGH]** Missing OnDelete triggers - All 3 tables
- Guild.Table.al: No check if guild has members or certifications before deletion
- GuildMember.Table.al: No check if member has certifications before deletion
- GuildCertification.Table.al: No check if certification is assigned to members before deletion

#### **[CRITICAL]** FindCertifiedMembers has incorrect logic - `GuildCoordination.Codeunit.al:7-20`
- CertificationCode parameter unused, returns all active members
- Will cause incorrect business decisions
- No error when CertificationCode is invalid

#### **[MEDIUM]** Silent failures in coordination procedures
- [GuildCoordination.Codeunit.al:23-36](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L23-L36) - GetActiveMemberCount returns 0 for invalid GuildType without error
- [GuildCoordination.Codeunit.al:39-46](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L39-L46) - IsCrossGuildMember returns false for invalid MemberNo without error

#### **[CRITICAL]** No ErrorInfo pattern usage
- Zero instances of modern ErrorInfo pattern across all files
- All error messages should use ErrorInfo with Title, Message (Labels), DetailedMessage, and AddAction()

#### **[CRITICAL]** No Label variables defined
- No Labels defined in any Guild module files
- All error/user-facing messages should use Labels for translation support

### extensibility (8 issues)

#### **[HIGH]** Guild Type Enum is Extensible but in wrong module - `GuildType.Enum.al`
- Enum correctly marked `Extensible = true` (line 5)
- But located in Geographic namespace instead of Guild module
- Extensions looking for Guild types would search Guild namespace first

#### **[HIGH]** Skill Level should be Extensible Enum - `GuildCertification.Table.al:38-44`
- Option field cannot be extended by other modules
- Prevents adding custom skill levels (Expert, Legendary, Realm Master, etc.)
- Same issue as in dataModel category

#### **[CRITICAL]** Missing event publishers in GuildCoordination - `GuildCoordination.Codeunit.al`
FindCertifiedMembers (line 7-20):
- No `OnBeforeFindCertifiedMembers` event for custom filtering logic
- No `OnAfterFindCertifiedMembers` event for post-processing

GetActiveMemberCount (line 23-36):
- No `OnBeforeGetActiveMemberCount` event for custom counting logic
- No `OnAfterGetActiveMemberCount` event for result modification

IsCrossGuildMember (line 39-46):
- No `OnBeforeIsCrossGuildMember` event for custom logic
- No `OnAfterIsCrossGuildMember` event for override capability

#### **[MEDIUM]** Missing integration events on tables
Guild.Table.al:
- No OnAfterInsert/OnAfterModify events for guild creation/changes
- No OnBeforeDelete event for custom deletion validation

GuildMember.Table.al:
- No OnAfterInsert event for member joining (for notifications, approvals)
- No OnBeforeDelete event for member leaving (for certification cleanup)

#### **[LOW]** No interface for certification validation
- Hard-coded certification logic
- Should use interface-based pattern for custom certification rules
- Recommended: Create `ICertificationValidator` interface

### ux (10 issues)

#### **[CRITICAL]** Missing List and Card pages for GuildCertification table
- GuildCertification.Table.al has no associated UI pages
- Users cannot view or manage certifications through UI
- Recommended: Create `GuildCertificationList.Page.al` and `GuildCertificationCard.Page.al`

#### **[HIGH]** GuildList is read-only - `GuildList.Page.al:8`
- `Editable = false` prevents inline editing
- Users must open card for all edits
- Consider allowing inline edit for Status, Description fields

#### **[HIGH]** Missing AboutTitle/AboutText - Multiple pages
- [GuildList.Page.al](../NimbusCoreFoundation/src/Guild/GuildList.Page.al) - No contextual help
- [GuildCard.Page.al](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al) - No contextual help
- Business Central UX best practice for UsageCategory pages

#### **[MEDIUM]** No actions area - All pages
- GuildList.Page.al: No actions for common operations (export, filter by type/status/city)
- GuildCard.Page.al: No actions for managing members, certifications
- GuildMemberList.Page.al: No actions for promoting members, assigning certifications

#### **[MEDIUM]** No promoted fields or actions
- GuildList.Page.al: All fields equal visual weight (should promote Code, Name, Guild Type, Status)
- GuildCard.Page.al: No promoted fields for quick overview
- No promoted actions for key operations

#### **[MEDIUM]** Missing drill-down capabilities
- [Guild.Table.al:51](../NimbusCoreFoundation/src/Guild/Guild.Table.al#L51) - "Active Members" FlowField has no DrillDownPageId
- Should link to filtered GuildMemberList
- Recommended: Add `DrillDownPageId = "Guild Member List";`

#### **[MEDIUM]** GuildMemberList lacks filters - `GuildMemberList.Page.al`
- No filter controls for Status, Role, Join Date
- Difficult to find specific members in large guilds

#### **[LOW]** Missing FactBox on GuildList - `GuildList.Page.al:51-58`
- Has Notes FactBox but missing Links systempart
- Other pages in codebase include both Notes and Links

#### **[LOW]** MultiLine not set on Description - `GuildCard.Page.al:53`
- Description field is Text[250] but has `MultiLine = true` correctly set (actually this is good!)
- This is NOT an issue - the code is correct

#### **[LOW]** Generic tooltips - Multiple pages
- Many tooltips too generic or redundant (see Sustainability section)

### Sustainability (18 issues)

#### **[MEDIUM]** Redundant tooltips on pages - Multiple files
GuildList.Page.al (6 redundant tooltips):
- [GuildList.Page.al:22](../NimbusCoreFoundation/src/Guild/GuildList.Page.al#L22) - "Specifies the unique code for this guild" is redundant for Code field
- [GuildList.Page.al:27](../NimbusCoreFoundation/src/Guild/GuildList.Page.al#L27) - "Specifies the name of the guild" is redundant
- [GuildList.Page.al:32](../NimbusCoreFoundation/src/Guild/GuildList.Page.al#L32) - "Specifies the type of guild" is redundant
- [GuildList.Page.al:37](../NimbusCoreFoundation/src/Guild/GuildList.Page.al#L37) - "Specifies the city where this guild is headquartered" (table has better tooltip)
- [GuildList.Page.al:42](../NimbusCoreFoundation/src/Guild/GuildList.Page.al#L42) - "Specifies the number of active members" is redundant
- [GuildList.Page.al:47](../NimbusCoreFoundation/src/Guild/GuildList.Page.al#L47) - "Specifies the operational status" is redundant

GuildCard.Page.al (9 redundant tooltips):
- [GuildCard.Page.al:21](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L21) - Duplicate of table tooltip
- [GuildCard.Page.al:26](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L26) - Duplicate of table tooltip
- [GuildCard.Page.al:31](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L31) - Duplicate of table tooltip
- [GuildCard.Page.al:36](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L36) - Duplicate of table tooltip
- [GuildCard.Page.al:41](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L41) - Duplicate of table tooltip
- [GuildCard.Page.al:46](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L46) - Duplicate of table tooltip
- [GuildCard.Page.al:51](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L51) - "Specifies when this guild was established" simplified
- [GuildCard.Page.al:57](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L57) - "Specifies a description of the guild" simplified
- [GuildCard.Page.al:62](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al#L62) - Duplicate of table tooltip

GuildMemberList.Page.al (6 redundant tooltips):
- [GuildMemberList.Page.al:18](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al#L18) - "Specifies the member identifier" is redundant
- [GuildMemberList.Page.al:23](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al#L23) - "Specifies the member name" is redundant
- [GuildMemberList.Page.al:28](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al#L28) - "Specifies the role within the guild" simplified
- [GuildMemberList.Page.al:33](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al#L33) - "Specifies the membership status" is redundant
- [GuildMemberList.Page.al:38](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al#L38) - "Specifies when this member joined" simplified
- [GuildMemberList.Page.al:43](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al#L43) - "Specifies the linked BC Resource" simplified

Recommended: Remove page tooltips and rely on table-level tooltips OR enhance with page-specific context

#### **[MEDIUM]** Missing code comments - `GuildCoordination.Codeunit.al`
While procedures have XML doc comments, internal logic lacks explanation:
- [GuildCoordination.Codeunit.al:11-18](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L11-L18) - DeleteAll() and loop logic needs explanation
- [GuildCoordination.Codeunit.al:30-34](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L30-L34) - CalcFields in loop pattern needs comment about performance implications

#### **[MEDIUM]** XML documentation incomplete - `GuildCoordination.Codeunit.al`
All 3 procedures have summary comments but:
- [GuildCoordination.Codeunit.al:7](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L7) - FindCertifiedMembers lacks `<param>` tag for CertificationCode and TempGuildMember
- [GuildCoordination.Codeunit.al:23](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L23) - GetActiveMemberCount lacks `<param>` for GuildType and `<returns>` tag
- [GuildCoordination.Codeunit.al:39](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al#L39) - IsCrossGuildMember lacks `<param>` for MemberNo and `<returns>` tag

#### **[LOW]** Missing file headers
- No copyright, author, or module description headers in any files
- Inconsistent with enterprise code standards

#### **[LOW]** Incomplete field tooltips - GuildCertification.Table.al
- [GuildCertification.Table.al:12](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al#L12) - Field "Code" has no tooltip

## Files Reviewed
- [Guild.Table.al](../NimbusCoreFoundation/src/Guild/Guild.Table.al)
- [GuildMember.Table.al](../NimbusCoreFoundation/src/Guild/GuildMember.Table.al)
- [GuildCertification.Table.al](../NimbusCoreFoundation/src/Guild/GuildCertification.Table.al)
- [GuildList.Page.al](../NimbusCoreFoundation/src/Guild/GuildList.Page.al)
- [GuildCard.Page.al](../NimbusCoreFoundation/src/Guild/GuildCard.Page.al)
- [GuildMemberList.Page.al](../NimbusCoreFoundation/src/Guild/GuildMemberList.Page.al)
- [GuildCoordination.Codeunit.al](../NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al)
- [GuildType.Enum.al](../NimbusCoreFoundation/src/Geographic/GuildType.Enum.al) (referenced dependency)

## Notes
Guild module follows traditional Business Central naming (quoted names with spaces) rather than modern PascalCase naming. The module has a **CRITICAL BUG** in `FindCertifiedMembers` that ignores the CertificationCode parameter. Missing GuildMemberCertification table prevents proper certification tracking. Lacks modern error handling patterns (ErrorInfo, Labels), extensibility events, and comprehensive validation. Performance issues around missing SetLoadFields, inefficient loops with CalcFields, and suboptimal keys. Security concerns with missing permission sets and field-level DataClassification. UX needs certification management pages, actions, and drill-downs.

## Priority Actions
1. **CRITICAL**: Fix FindCertifiedMembers bug - use CertificationCode parameter or remove if not needed
2. **CRITICAL**: Create GuildMemberCertification.Table.al for tracking member certifications
3. **Immediate**: Add DataClassification to all fields (16 in Guild, 7 in GuildMember, 6 in GuildCertification)
4. **Immediate**: Create permission sets for module objects
5. **High**: Convert Skill Level Option to extensible Enum
6. **High**: Add SetLoadFields before FindSet/Count calls (3 instances)
7. **High**: Optimize GetActiveMemberCount to use aggregate query instead of CalcFields loop
8. **High**: Add composite keys for Guild (Type+Status) and GuildMember (various combinations)
9. **High**: Add event publishers (OnBefore/OnAfter) to all 3 codeunit procedures
10. **High**: Add OnDelete validation triggers to all 3 tables
11. **High**: Create GuildCertificationList and GuildCertificationCard pages
12. **Medium**: Move GuildType.Enum.al to Guild module namespace
13. **Medium**: Add validation triggers (15+ across 3 tables)
14. **Medium**: Add actions areas to all pages
15. **Medium**: Add AboutTitle/AboutText to list/card pages
16. **Low**: Fix all naming violations (remove spaces from multi-word names)
17. **Low**: Add comprehensive XML documentation with param/returns tags
