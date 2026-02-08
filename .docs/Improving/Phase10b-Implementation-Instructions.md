# Phase 10b Implementation Instructions

**Status**: Human decisions COMPLETE. Ready for mechanical implementation.
**Pre-Production Code**: No deployed data. "Breaking changes" cost ZERO. No migration logic needed.
**Tool Constraints**: Same as improvement-instructions.md (Glob/Grep/Read/Edit/Write only, git via Bash).

---

## CRITICAL: Read Before Starting

1. Read `improvement-progress.json` to check what's already done
2. Run `git status` to check for uncommitted work
3. If on main: `git checkout -b improve/phase10b-2026-02-08`
4. If already on an improve branch: STAY ON IT
5. Commit after each batch completes

---

## Batch 1: New Tables + Pages (Parallelizable — 7 agents)

Each agent creates one table (+ pages if specified). Use standard AL patterns.
**All new tables MUST have**: `DataClassification = CustomerContent;`, `Extensible = true;` on any enums, proper `Caption` and `ToolTip` on all fields.

### NAMING CONVENTION (applies to ALL batches — read this carefully)

**Source of truth:** `ArchitecturePlanning.md` in the Knowledge repo.

**Object names (tables, pages, codeunits, enums):**
- PascalCase, NO spaces, NO quotes: `table 80013 GuildMemberCertification`
- WRONG: `table 80013 "Guild Member Certification"`

**Field names in base tables (your own tables):**
- PascalCase, NO spaces, NO quotes, NO prefix: `field(1; CityCode; Code[20])`
- WRONG: `field(1; "City Code"; Code[20])`

**Field names in table extensions (extending BC standard tables):**
- AppSource extensions (80000-83999): add `NIM` prefix: `field(80001; NIMCityCode; Code[20])`
- PTE extensions (50000-64999): add `PTE` prefix: `field(51000; PTERealmCode; Code[10])`
- The prefix goes DIRECTLY before the PascalCase name, no separator

**Referencing CUSTOM objects (this project, 50000-83999 range):**
- Use PascalCase, NO quotes: `TableRelation = City;`, `Enum ClimateZone`, `TableRelation = GuildMember.GuildCode;`
- WRONG: `TableRelation = "Climate Zone";`, `Enum "Guild Type"`

**Referencing STANDARD BC objects (Microsoft base tables):**
- Keep quoted names WITH spaces: `TableRelation = "Job Task"."Job Task No." where("Job No." = field(JobNo));`
- These are Microsoft's names and cannot be changed

**CRITICAL: VERIFY BEFORE WRITING** — Always `Read` existing source files FIRST to get actual post-Phase-9 object names, field names, and NIM/PTE prefixes before writing any TableRelation, Enum reference, or code that references existing objects. Phase 9 renamed 451 objects and 1751 fields. Do NOT assume names from the templates below are correct — verify them against the actual files.

### Agent 1A: Guild Member Certification Junction (NimbusCoreFoundation)

**Create** `NimbusCoreFoundation/src/Guild/GuildMemberCertification.Table.al`:
```al
table 80013 GuildMemberCertification
{
    Caption = 'Guild Member Certification';
    DataClassification = CustomerContent;

    fields
    {
        field(1; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            // VERIFY: Read GuildMember.Table.al to confirm table name and field name
            TableRelation = GuildMember.GuildCode;
        }
        field(2; MemberNo; Code[20])
        {
            Caption = 'Member No.';
            // VERIFY: Read GuildMember.Table.al to confirm field name
            TableRelation = GuildMember.MemberNo;
        }
        field(3; CertificationCode; Code[20])
        {
            Caption = 'Certification Code';
            // VERIFY: Read GuildCertification.Table.al to confirm table/field name
            TableRelation = GuildCertification.Code;
        }
        field(10; CertificationDate; Date)
        {
            Caption = 'Certification Date';
            ToolTip = 'Specifies when this certification was granted.';
        }
        field(20; ExpiryDate; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies when this certification expires.';
        }
        field(30; Status; Enum CertificationStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this certification.';
        }
    }

    keys
    {
        key(PK; GuildCode, MemberNo, CertificationCode) { Clustered = true; }
        key(ByCertification; CertificationCode, Status) { }
        key(ByExpiry; ExpiryDate, Status) { }
    }
}
```

**Create** `NimbusCoreFoundation/src/Guild/CertificationStatus.Enum.al`:
```al
enum 80013 CertificationStatus
{
    Extensible = true;
    Caption = 'Certification Status';

    value(0; Active) { Caption = 'Active'; }
    value(1; Expired) { Caption = 'Expired'; }
    value(2; Suspended) { Caption = 'Suspended'; }
    value(3; Revoked) { Caption = 'Revoked'; }
}
```

**Create** `NimbusCoreFoundation/src/Guild/GuildMemberCertificationList.Page.al`:
Standard List page. SourceTable = GuildMemberCertification. Show all fields in repeater. ApplicationArea = All. UsageCategory = Lists.

**Modify** `NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al`:
Find `FindCertifiedMembers` procedure. Fix it to actually filter by CertificationCode using the new junction table:
- Query GuildMemberCertification where CertificationCode matches AND Status = Active
- For each result, Get the GuildMember and add to temp table
- The current implementation ignores the CertificationCode parameter — that's the bug being fixed

**Commit message**: `Phase 10b: Add Guild Member Certification junction table and fix FindCertifiedMembers`

---

### Agent 1B: Task Template (NimbusExhibition)

**Create** `NimbusExhibition/src/Project/TaskTemplate.Table.al`:
```al
table 82031 TaskTemplate
{
    Caption = 'Task Template';
    DataClassification = CustomerContent;
    LookupPageId = TaskTemplateList;
    DrillDownPageId = TaskTemplateList;

    fields
    {
        field(1; Code; Code[20]) { Caption = 'Code'; NotBlank = true; }
        field(2; Description; Text[100]) { Caption = 'Description'; ToolTip = 'Specifies the description of this task template.'; }
        field(10; ConservationContext; Text[100]) { Caption = 'Conservation Context'; ToolTip = 'Specifies the conservation context this template applies to.'; }
        field(20; EstimatedDurationDays; Decimal) { Caption = 'Estimated Duration (Days)'; MinValue = 0; ToolTip = 'Specifies the estimated number of days for this task.'; }
        field(30; RequiresApproval; Boolean) { Caption = 'Requires Approval'; InitValue = false; ToolTip = 'Specifies whether tasks created from this template require approval.'; }
        field(40; DefaultPriority; Integer) { Caption = 'Default Priority'; MinValue = 1; MaxValue = 5; InitValue = 3; ToolTip = 'Specifies the default priority for tasks created from this template.'; }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
    }
}
```

**Create** `NimbusExhibition/src/Project/TaskTemplateList.Page.al`:
Standard List page. Show all fields in repeater.

**Modify** `NimbusExhibition/src/Project/JobTask.TableExt.al`:
VERIFY: Read the file first. The field may be named `NIMTaskTemplateCode` (NIM prefix was added by Phase 9 for AppSource extension fields in 80000-83999 range). Find the TaskTemplateCode field and add `TableRelation = TaskTemplate;`

**Commit message**: `Phase 10b: Add Task Template table and wire to Job Task extension`

---

### Agent 1C: Event Broadcast Recipient Junction (RiniMultiRealmSportsBroadcasting)

**Create** `RiniMultiRealmSportsBroadcasting/src/Integration/EventBroadcastRecipient.Table.al`:
```al
table 55202 EventBroadcastRecipient
{
    Caption = 'Event Broadcast Recipient';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EventNo; Code[20]) { Caption = 'Event No.'; /* VERIFY: Read the actual EventHeader table/tableext file to get the correct object name and primary key field name */ }
        field(2; CityCode; Code[20]) { Caption = 'City Code'; TableRelation = City; ToolTip = 'Specifies the city receiving this broadcast.'; }
        field(10; BroadcastChannel; Code[20]) { Caption = 'Broadcast Channel'; ToolTip = 'Specifies which channel broadcasts to this city.'; }
        field(20; TargetViewership; Integer) { Caption = 'Target Viewership'; ToolTip = 'Specifies the expected audience size for this city.'; }
    }

    keys
    {
        key(PK; EventNo, CityCode) { Clustered = true; }
        key(ByCity; CityCode, EventNo) { }
    }
}
```

**Create** `RiniMultiRealmSportsBroadcasting/src/Integration/EventBroadcastRecipients.Page.al`:
Standard ListPart page (for embedding in Event Card). Show CityCode, BroadcastChannel, TargetViewership.

**Modify** `RiniMultiRealmSportsBroadcasting/src/Integration/EventHeader.TableExt.al`:
Mark the old `BroadcastDistributionList` Text field as `ObsoleteState = Pending; ObsoleteReason = 'Use Event Broadcast Recipient table instead.';`

**Commit message**: `Phase 10b: Add Event Broadcast Recipient junction table, deprecate comma-separated field`

---

### Agent 1D: Clearance Arena Restriction Junction (RiniFighterProgressionAnalytics)

**Create** `RiniFighterProgressionAnalytics/src/HealthInjury/ClearanceArenaRestriction.Table.al`:
```al
table 54030 ClearanceArenaRestriction
{
    Caption = 'Medical Clearance Arena Restriction';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ClearanceNo; Code[20]) { Caption = 'Clearance No.'; /* VERIFY: Read MedicalClearance.Table.al for actual table+field names */ TableRelation = MedicalClearance.ClearanceNo; }
        field(2; ArenaCode; Code[20]) { Caption = 'Arena Code'; /* VERIFY: Read ArenaProfile.Table.al for actual table+field names */ TableRelation = ArenaProfile.ArenaCode; ToolTip = 'Specifies the restricted arena.'; }
        field(10; RestrictionReason; Text[100]) { Caption = 'Restriction Reason'; ToolTip = 'Specifies why this arena is restricted for this clearance.'; }
    }

    keys
    {
        key(PK; ClearanceNo, ArenaCode) { Clustered = true; }
        key(ByArena; ArenaCode) { }
    }
}
```

**Create** ListPart page for embedding in Medical Clearance Card.

**Modify** `MedicalClearance.Table.al`: Mark old `RestrictedArenaCodes` Text field as `ObsoleteState = Pending;`

**Commit message**: `Phase 10b: Add Clearance Arena Restriction junction table`

---

### Agent 1E: Season Master Table (RiniDimensionalTournamentBrackets)

**Create** `RiniDimensionalTournamentBrackets/src/Structure/Season.Table.al`:
```al
table 53030 Season
{
    Caption = 'Season';
    DataClassification = CustomerContent;
    LookupPageId = SeasonList;
    DrillDownPageId = SeasonList;

    fields
    {
        field(1; Code; Code[20]) { Caption = 'Season Code'; NotBlank = true; }
        field(2; Description; Text[100]) { Caption = 'Description'; ToolTip = 'Specifies the season description.'; }
        field(10; StartDate; Date) { Caption = 'Start Date'; ToolTip = 'Specifies when this season begins.'; }
        field(11; EndDate; Date) { Caption = 'End Date'; ToolTip = 'Specifies when this season ends.'; }
        field(20; Status; Enum SeasonStatus) { Caption = 'Status'; ToolTip = 'Specifies the current season status.'; }
        field(30; DefaultTournamentFormat; Code[20]) { Caption = 'Default Tournament Format'; ToolTip = 'Specifies the default format for tournaments in this season.'; }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
        key(ByDate; StartDate, Status) { }
    }
}
```

**Create** `RiniDimensionalTournamentBrackets/src/Structure/SeasonStatus.Enum.al`:
Values: Upcoming(0), Active(1), Completed(2), Archived(3)

**Create** `RiniDimensionalTournamentBrackets/src/Structure/SeasonList.Page.al`:
Standard List page. Show all fields.

**Create** `RiniDimensionalTournamentBrackets/src/Structure/SeasonCard.Page.al`:
Standard Card page with General and Settings groups.

**Modify** `TournamentTemplate.Table.al` and `EventHeader.TableExt.al`:
Find any `SeasonCode` fields — add `TableRelation = Season;`

**Commit message**: `Phase 10b: Add Season master table with status tracking`

---

### Agent 1F: Communication Protocol Pages (NimbusCoreFoundation)

**Create** `NimbusCoreFoundation/src/Communication/CommunicationProtocolList.Page.al`:
Standard List page. SourceTable = CommunicationProtocol. Read the existing table first to get exact field names. CardPageId = CommunicationProtocolCard. UsageCategory = Lists. ApplicationArea = All.

**Create** `NimbusCoreFoundation/src/Communication/CommunicationProtocolCard.Page.al`:
Standard Card page. Groups: General (Code, Description, ProtocolType), Settings (PriorityLevel, Timeout, RetryCount, RetryDelay), Status (Active, LastUsedDate).

**Read the table first** to get exact field names — they may have changed during Phase 9 naming.

**Commit message**: `Phase 10b: Add Communication Protocol List and Card pages`

---

### Agent 1G: Conservation Context Table (NimbusExhibition)

**Create** `NimbusExhibition/src/Project/ConservationContext.Table.al`:
```al
table 82033 ConservationContext
{
    Caption = 'Conservation Context';
    DataClassification = CustomerContent;
    LookupPageId = ConservationContextList;
    DrillDownPageId = ConservationContextList;

    fields
    {
        field(1; Code; Code[20]) { Caption = 'Code'; NotBlank = true; }
        field(2; Description; Text[100]) { Caption = 'Description'; ToolTip = 'Specifies the conservation context description.'; }
        field(10; ContextType; Enum ConservationType) { Caption = 'Context Type'; ToolTip = 'Specifies the type of conservation activity.'; }
        field(20; PrimarySpeciesCode; Code[20]) { Caption = 'Primary Species Code'; ToolTip = 'Specifies the primary species involved.'; }
        field(30; ClimateZone; Enum ClimateZone) { Caption = 'Climate Zone'; ToolTip = 'Specifies the climate zone for this context.'; }
        field(40; ConservationRequirements; Text[250]) { Caption = 'Special Requirements'; ToolTip = 'Specifies any special conservation requirements.'; }
        field(50; RegulatoryRestrictions; Text[250]) { Caption = 'Regulatory Restrictions'; ToolTip = 'Specifies applicable regulatory restrictions.'; }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
        key(ByType; ContextType, ClimateZone) { }
    }
}
```

**Create** `NimbusExhibition/src/Project/ConservationType.Enum.al`:
Values: SpeciesProtection(0), HabitatRestoration(1), BreedingProgram(2), MedicalCare(3), PublicEducation(4)

**Create** `NimbusExhibition/src/Project/ConservationContextList.Page.al` and Card page.

**Modify** `Job.TableExt.al`: Change ConservationContext field to Code[20] type and add `TableRelation = ConservationContext;`
If field type can't change (existing extension field), add a NEW field `ConservationContextCode` Code[20] with TableRelation, and mark the old Text field ObsoleteState = Pending.

**Commit message**: `Phase 10b: Add Conservation Context structured table`

---

## Batch 2: Route Difficulty Standardization (Single agent — cross-module)

**This requires ONE agent** because it touches 4 modules simultaneously.

### Agent 2A: Route Difficulty 5-Level System

**Step 1: Read current state**
- Read `NimbusSupply/src/Setup/RouteDifficultyLevel.Enum.al` — currently has Green/Yellow/Orange/Red
- Read `NimbusSupply/src/Route/RouteDifficulty.Table.al` — lookup table exists with CostMultiplier

**Step 2: Update the enum** to 5-level descriptive system.
Edit `RouteDifficultyLevel.Enum.al`:
- Change value names: `" "` → keep as blank, Green→Easy, Yellow→Moderate, Orange→Difficult, Red→Hazardous
- ADD value(5; Extreme) with Caption 'Extreme'
- Keep Extensible = true

**Step 3: Update RouteDifficulty table records**
The table already has CostMultiplier field. Update any seed/init procedures to use new names:
- Easy: 1.0
- Moderate: 1.25
- Difficult: 1.5
- Hazardous: 2.0
- Extreme: 2.5

**Step 4: Grep for old enum references**
Search across ALL extensions for references to `::Green`, `::Yellow`, `::Orange`, `::Red` in context of RouteDifficultyLevel.
Update each to `::Easy`, `::Moderate`, `::Difficult`, `::Hazardous`.

**Step 5: Check BranMysticalRoutePlanning** for any separate difficulty references and align.

**Commit message**: `Phase 10b: Standardize route difficulty to 5-level system across all modules`

---

## Batch 3: Patron/Tier Consolidation + Setup Population (3 agents)

### Agent 3A: Consolidate Relationship Tier + Patron Classification (NimbusExhibition)

**Decision**: They're the same concept. Consolidate to one system.

**Step 1: Read current state**
- Read `NimbusExhibition/src/CRM/PatronClassification.Enum.al` — already exists from Phase 10a
- Read `NimbusExhibition/src/CRM/Contact.TableExt.al` — has both RelationshipTier and PatronClassification fields
- Read `NimbusExhibition/src/CRM/CRMManager.Codeunit.al` — has CalculateRelationshipTier and UpdatePatronClassification

**Step 2: Keep RelationshipTier as the enum**
If RelationshipTier is still an Option field, convert it to use the existing PatronClassification enum (or create a RelationshipTier enum with Bronze/Silver/Gold/Platinum).

**Step 3: Update CRMManager**
- CalculateRelationshipTier should return an enum value, not Text
- Remove or redirect UpdatePatronClassification to use the same enum
- Fix the 'Standard' vs 'Bronze' mismatch — default should be Bronze(0)

**Step 4: Mark duplicate field as obsolete**
If both fields exist, mark the PatronClassification Text field as ObsoleteState = Pending.

**Step 5: Add tier thresholds to ExhibitionSetup (10b-009)**
Read `NimbusExhibition/src/Setup/ExhibitionSetup.Table.al` and add fields:
```
field(50; PlatinumEventThreshold; Integer) { InitValue = 10; }
field(51; PlatinumDonationThreshold; Decimal) { InitValue = 10000; }
field(52; GoldEventThreshold; Integer) { InitValue = 5; }
field(53; GoldDonationThreshold; Decimal) { InitValue = 5000; }
field(54; SilverEventThreshold; Integer) { InitValue = 3; }
field(55; SilverDonationThreshold; Decimal) { InitValue = 1000; }
```
Update CRMManager to read thresholds from setup instead of hardcoded values.

**Commit message**: `Phase 10b: Consolidate Relationship Tier and Patron Classification, add configurable thresholds`

---

### Agent 3B: Manufacturing Setup Population (NimbusManufacturing)

**Step 1: Read** `NimbusManufacturing/src/Setup/ManufacturingSetup.Table.al`

**Step 2: Add new fields** (check which already exist first):
- DefaultDepositPct (Decimal, InitValue=30, MinValue=0, MaxValue=100)
- MinCustomOrderAmount (Decimal, InitValue=1000, MinValue=0)
- MinPriorityRating (Integer, InitValue=1, MinValue=1)
- MaxPriorityRating (Integer, InitValue=5, MinValue=1)
- MinEnchantmentLevel (Integer, InitValue=1, MinValue=0)
- MaxEnchantmentLevel (Integer, InitValue=10, MinValue=1)
- QualityPassThresholdPct (Decimal, InitValue=85, MinValue=0, MaxValue=100)
- CriticalDefectThreshold (Integer, InitValue=0)

**Step 3: Add TableRelations** to existing DefaultWorkCenter and DefaultQualityProfile fields.

**Step 4: Update setup page** — add groups for Custom Orders, Production, Enchantment, Quality.

**Step 5: Wire business logic** — update CustomOrderProcessor, ProductionOrderManager, QualityCheckpointEngine to read from setup table instead of hardcoded values.

**Commit message**: `Phase 10b: Populate Manufacturing Setup with configurable business rules`

---

### Agent 3C: Task Dependency Validation (NimbusExhibition)

**Step 1: Read** `NimbusExhibition/src/Project/JobTask.TableExt.al` — find DependencyTaskNo field

**Step 2: Add TableRelation** with job filter:
`TableRelation = "Job Task"."Job Task No." where("Job No." = field(/* VERIFY: Read JobTask.TableExt.al to get the actual field name for JobNo */));`
Note: "Job Task" is a standard BC table — use quoted BC field names. But the LEFT side of `field()` references THIS extension's field name, which uses Phase 9 naming (no spaces). Read the actual tableextension file to get the correct field names.

**Step 3: Add OnValidate trigger** with:
- Self-reference check (DependencyTaskNo = JobTaskNo → Error)
- Circular dependency check (recursive: does target eventually depend on source?)
- Dependency exists check

**Commit message**: `Phase 10b: Add task dependency validation with circular reference detection`

---

## Batch 4: Option→Enum Conversion (Parallelizable — up to 5 agents by extension group)

**CRITICAL PATTERN**: For each Option field:
1. Read the table to get exact OptionMembers values and their order
2. Create a new Enum file with matching values (ordinals MUST match option positions)
3. Change field type from `Option` to `Enum NewEnumName`
4. Remove `OptionMembers` and `OptionCaption` properties
5. Update any code referencing `FieldName::Value` syntax (should work unchanged if names match)

**Discovery step** (run FIRST): Grep `; Option\)` in all *.Table.al files to get the full list. Read each file to get the OptionMembers values.

### Agent 4A: Nimbus Extensions (NimbusCoreFoundation, NimbusSupply, NimbusExhibition, NimbusManufacturing)

Convert all Option fields found in these 4 extensions to Extensible Enums.

### Agent 4B: Thorin + Bran Extensions

Convert all Option fields in ThorinDwarvenAleQualityTracking, ThorinTavernNetworkRelationshipManagement, ThorinCommunityEventOrchestration, BranArcaneScrollProcessing, BranCaravanFestivalCoordination, BranMysticalRoutePlanning.

### Agent 4C: Rini Extensions

Convert all Option fields in RiniDimensionalTournamentBrackets, RiniFighterProgressionAnalytics, RiniMultiRealmSportsBroadcasting.

### Agent 4D: Weltina Extensions

Convert all Option fields in WeltinaAdvancedCreatureCareProtocols, WeltinaMultiHabitatManagement, WeltinaPatronAuctionManagement.

### Agent 4E: Delyra Extensions

Convert all Option fields in DelyraEnchantmentRefreshServices, DelyraMultiplanarWorkCenters, DelyraPortalShopManagement.

**Commit message per agent**: `Phase 10b: Convert Option fields to Extensible Enums in {ExtensionGroup}`

---

## Batch 5: Text→Enum Conversion (Parallelizable — 3 agents by domain)

Same pattern as Batch 4 but for Text fields that should be enums.

### Agent 5A: Medical + Combat Vocabulary (RiniFighterProgressionAnalytics)

**Create enums**:
- `InjuryType`: Fracture(0), Sprain(1), Strain(2), Laceration(3), Contusion(4), Concussion(5), Dislocation(6), Other(7)
- `BodyRegion`: Head(0), Neck(1), Torso(2), LeftArm(3), RightArm(4), LeftLeg(5), RightLeg(6), Back(7)
- `FightingStyle`: CloseCombat(0), LongRange(1), Grappling(2), MixedTechniques(3), Defensive(4), Aggressive(5)
- `SkillCategory`: Offensive(0), Defensive(1), Mobility(2), Tactical(3)
- `CompensationFrequency`: Monthly(0), Weekly(1), PerSession(2), MilestoneBased(3)
- `ArenaCompatibility`: Strong(0), Moderate(1), Weak(2)
- `PeerRankTier`: Bronze(0), Silver(1), Gold(2), Platinum(3), Diamond(4)

Change corresponding Text fields to Enum type. Remove any hardcoded text comparisons in codeunits — replace with enum comparisons.

### Agent 5B: Career + Role Vocabulary (RiniFighterProgressionAnalytics)

**Create enums**:
- `PostCareerRole`: Instructor(0), Coach(1), Scout(2), Commentator(3), Administrator(4), ArenaManager(5)
- `RoleType`: (Read PlacementOpportunity to discover values)
- `CombatStyleFocus`: (Read Mentorship tables to discover values)

Change corresponding Text fields. Update codeunit references.

### Agent 5C: Cultural Tradition (Cross-module)

**Decision**: Make this a lookup TABLE, not an enum (user-defined content).

**Create** `NimbusCoreFoundation/src/Cultural/CulturalTradition.Table.al`:
Simple master table: Code(Code[20]), Description(Text[100]), RealmCode(Code[10] with TableRelation)

**Create** List page.

Find all `CulturalTradition` Text fields across extensions. Change to Code[20] with `TableRelation = CulturalTradition;`

**Commit message per agent**: `Phase 10b: Convert Text fields to Enums/Tables in {Domain}`

---

## Batch 6: Terminology Standardization (Single agent)

### Agent 6A: Realm vs Country/Region

**Decision**: Code uses BC standard `Country/Region`. User-facing captions use "Realm".

**Step 1**: Grep for `Country/Region` in Caption and ToolTip properties across all extensions.
**Step 2**: Where Caption says "Country/Region Code", change to `Caption = 'Realm Code';`
**Step 3**: Where ToolTip mentions "country/region", change to "realm"
**Step 4**: Do NOT change field names, variable names, or TableRelation — only captions and tooltips

**Commit message**: `Phase 10b: Standardize user-facing terminology to use Realm instead of Country/Region`

---

## Items Already Complete (Skip)

- **10b-003**: BroadcastingSetup already exists from Phase 10a with all fields
- **10b-007**: PatronClassification enum already created in Phase 10a preBatch
- **10b-014**: Included in Agent 3A (tier thresholds)
- **10b-015**: Same as Route Difficulty (Batch 2)
- **10b-016**: Included in Agent 3A (consolidation)
- **10b-017**: Included in Batch 4 (Option→Enum)

---

## Execution Order

```
Batch 1 (7 parallel agents) → commit each
Batch 2 (1 agent, cross-module) → commit
Batch 3 (3 parallel agents) → commit each
Batch 4 (5 parallel agents) → commit each
Batch 5 (3 parallel agents) → commit each
Batch 6 (1 agent) → commit
```

Total: ~20 agent invocations across 6 batches.

After all batches: Update `improvement-progress.json` with Phase 10b completion stats.

---

## Git Commit Protocol

- Branch: `improve/phase10b-2026-02-08`
- Commit after each agent completes (not after each file)
- `git add` specific files (not `git add .`)
- Include `Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>` in commit messages
- Update improvement-progress.json after each batch
