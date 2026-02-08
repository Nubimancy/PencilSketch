# Phase 10b: Data Model Decisions - DECISIONS COMPLETE

**Status**: ALL DECISIONS MADE — Ready for implementation
**Items**: 31 architectural decisions (20 unique, 11 duplicates/included)
**Implementation Plan**: See `Phase10b-Implementation-Instructions.md`
**Prerequisite**: Phase 10a complete ✓
**Created**: 2026-02-08
**Decisions Made**: 2026-02-08

### Decision Summary
| Item | Decision | Notes |
|------|----------|-------|
| 10b-001 | Option A: Simple junction | Fix FindCertifiedMembers bug |
| 10b-002 | Option A: Implement templates | Complete the feature |
| 10b-003 | **ALREADY DONE** (Phase 10a) | BroadcastingSetup exists |
| 10b-004 | Option A: Junction table | Replace comma-separated field |
| 10b-005 | Option A: Junction table | Consistency with 10b-004 |
| 10b-006 | Option A: Season table | Foundational for sports system |
| 10b-007 | **ALREADY DONE** (Phase 10a) | PatronClassification enum exists |
| 10b-008 | Implement pages | Quick win, table exists |
| 10b-009 | Option A: Setup fields | Add 6 threshold fields to ExhibitionSetup |
| 10b-010 | Option A: 5-level (no interface) | Standardize, skip interface pattern |
| 10b-011 | Implement all at once | 46 Option fields, zero migration cost |
| 10b-012 | Implement all groups | Define sensible defaults, all Extensible |
| 10b-013 | Implement | Wire existing skeleton to business logic |
| 10b-014 | Per 10b-009 | Included in Agent 3A |
| 10b-015 | Per 10b-010 | Duplicate |
| 10b-016 | Option A: Consolidate | Same concept, merge to RelationshipTier |
| 10b-017 | Per 10b-011 | Included in Batch 4 |
| 10b-018 | Option C: Contextual | Code=BC standard, Captions="Realm" |
| 10b-019 | Option A: Create table | Conservation is core domain |
| 10b-020 | Validation only | Defer multi-level dependencies |

---

## Executive Summary

Phase 10b addresses complex data model and architectural decisions that require human judgment. These 31 items involve business logic understanding, schema design choices, and architectural trade-offs that cannot be automated.

### Categories
1. **Missing Tables** (8 items) - Junction tables, template tables, configuration tables
2. **Complex Enum Conversions** (12 items) - Option/Text fields with business logic dependencies
3. **Setup Table Design** (4 items) - What fields to include, default values, structure
4. **Architectural Conflicts** (4 items) - Duplicate systems, conflicting approaches
5. **Schema Refactoring** (3 items) - Multi-table changes, relationships

### Risk Assessment
- **HIGH Risk** (Breaking Changes): 11 items - Require table structure changes, may need data migration
- **MEDIUM Risk** (Logic Changes): 14 items - Affect business logic but no schema changes
- **LOW Risk** (Enhancements): 6 items - Optional improvements, backward compatible

### Dependencies
- 8 items block other improvements (marked with 🔒)
- 12 items have cross-module impacts (marked with 🔗)
- 7 items require business stakeholder input (marked with 💼)

---

## Category 1: Missing Tables

### Item 10b-001: Guild Member Certification Junction Table 🔒
**Status**: Missing Table - Architecture Decision Required
**Priority**: HIGH
**Effort**: 4-6 hours
**Risk**: MEDIUM (new table, no breaking changes to existing)

#### Current State
- **Files Affected**:
  - `NimbusCoreFoundation/src/Guild/GuildMember.Table.al`
  - `NimbusCoreFoundation/src/Guild/GuildCertification.Table.al`
  - `NimbusCoreFoundation/src/Guild/GuildCoordination.Codeunit.al`

- **Problem**:
  - `FindCertifiedMembers(CertificationCode)` procedure exists (line 7-20 of GuildCoordination.Codeunit.al)
  - The CertificationCode parameter is **completely ignored** - procedure just returns all active guild members
  - No way to track which members have which certifications

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusCoreFoundation-Guild.md` lines 70-73, 77-81

#### Root Cause
Missing many-to-many junction table between Guild Members and Certifications.

#### Proposed Solutions

**Option A: Simple Junction Table (Recommended)**
```al
table 80013 "Guild Member Certification"
{
    Caption = 'Guild Member Certification';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Guild Code"; Code[20])
        {
            Caption = 'Guild Code';
            TableRelation = "Guild Member"."Guild Code";
        }
        field(2; "Member No."; Code[20])
        {
            Caption = 'Member No.';
            TableRelation = "Guild Member"."Member No.";
        }
        field(3; "Certification Code"; Code[20])
        {
            Caption = 'Certification Code';
            TableRelation = "Guild Certification"."Code";
        }
        field(10; "Certification Date"; Date)
        {
            Caption = 'Certification Date';
        }
        field(20; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
        }
        field(30; "Status"; Enum "Certification Status")
        {
            Caption = 'Status';
        }
    }

    keys
    {
        key(PK; "Guild Code", "Member No.", "Certification Code")
        {
            Clustered = true;
        }
        key(ByCertification; "Certification Code", Status)
        {
            // For FindCertifiedMembers queries
        }
        key(ByExpiry; "Expiry Date", Status)
        {
            // For renewal notifications
        }
    }
}
```

**Pros**:
- Standard AL pattern for many-to-many relationships
- Simple to implement
- Enables proper certification tracking
- Low risk - doesn't break existing code

**Cons**:
- Requires creating new enum `Certification Status` (Active, Expired, Suspended, Revoked)
- Need to create List/Card pages
- Need to update GuildCoordination.FindCertifiedMembers implementation

---

**Option B: Extended Junction with Verification History**
Include fields for:
- Verified By (Code[20]) - Who verified the certification
- Verification Date (Date)
- Renewal Count (Integer)
- Notes (Text[250])

**Pros**:
- More complete audit trail
- Supports compliance requirements
- Better for regulated industries

**Cons**:
- More complex initial implementation (6-8 hours)
- May be over-engineered for current needs
- Requires more UI work

---

**Option C: Defer - Document Limitation**
Leave as-is, document that `FindCertifiedMembers` doesn't actually filter by certification.

**Pros**:
- No development effort

**Cons**:
- Critical business logic bug remains unfixed
- Misleading procedure name and parameter
- Blocks Guild module from being production-ready

---

#### Files to Create/Modify

**Create**:
- `NimbusCoreFoundation/src/Guild/GuildMemberCertification.Table.al`
- `NimbusCoreFoundation/src/Guild/GuildMemberCertificationList.Page.al`
- `NimbusCoreFoundation/src/Guild/CertificationStatus.Enum.al` (if Option A or B)

**Modify**:
- `GuildCoordination.Codeunit.al` - Fix FindCertifiedMembers implementation:
  ```al
  procedure FindCertifiedMembers(CertificationCode: Code[20]; var TempGuildMember: Record "Guild Member" temporary)
  var
      GuildMemberCert: Record "Guild Member Certification";
      GuildMember: Record "Guild Member";
  begin
      TempGuildMember.DeleteAll();

      GuildMemberCert.SetRange("Certification Code", CertificationCode);
      GuildMemberCert.SetRange(Status, GuildMemberCert.Status::Active);
      if GuildMemberCert.FindSet() then
          repeat
              if GuildMember.Get(GuildMemberCert."Guild Code", GuildMemberCert."Member No.") then begin
                  TempGuildMember := GuildMember;
                  TempGuildMember.Insert();
              end;
          until GuildMemberCert.Next() = 0;
  end;
  ```

- Add integration events to codeunit (OnBeforeInsertCertification, OnAfterCertificationExpiry, etc.)

#### Dependencies
- **Blocks**: Guild certification tracking functionality
- **Required By**: Guild module business logic
- **Impacts**: None (new table, isolated change)

#### Recommendation
**Option A** - Simple junction table is the right balance. It's a standard AL pattern, low risk, and fixes a critical business logic bug. The implementation is straightforward and well-understood.

**Estimated Effort**: 4 hours implementation + 1 hour testing = 5 hours total

---

### Item 10b-002: Task Template Table (NimbusExhibition) 💼
**Status**: Missing Table - Incomplete Feature
**Priority**: MEDIUM
**Effort**: 6-8 hours
**Risk**: MEDIUM (affects existing field)

#### Current State
- **Files Affected**:
  - `NimbusExhibition/src/Project/JobTask.TableExt.al` (field 82010 "Task Template Code")
  - No corresponding Task Template table exists

- **Problem**:
  - Field 82010 "Task Template Code" (Code[20]) exists on Job Task table extension
  - **No TableRelation** - can enter any value without validation
  - **No template table** - field is completely non-functional
  - Suggests incomplete feature implementation

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusExhibition-Project.md` lines 33-36, 229

#### Root Cause
Template feature was started but never completed. Field added to Job Task but supporting infrastructure missing.

#### Proposed Solutions

**Option A: Implement Task Template Table (Recommended)**
```al
table 82031 "Task Template"
{
    Caption = 'Task Template';
    DataClassification = CustomerContent;
    LookupPageId = "Task Template List";
    DrillDownPageId = "Task Template List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
        }
        field(10; "Task Type"; Code[20])
        {
            Caption = 'Task Type';
            TableRelation = "Job Task Type";
        }
        field(15; "Conservation Context"; Text[100])
        {
            Caption = 'Conservation Context';
        }
        field(20; "Estimated Duration (Days)"; Decimal)
        {
            Caption = 'Estimated Duration (Days)';
            MinValue = 0;
        }
        field(30; "Requires Approval"; Boolean)
        {
            Caption = 'Requires Approval';
            InitValue = false;
        }
        field(40; "Default Priority"; Integer)
        {
            Caption = 'Default Priority';
            MinValue = 1;
            MaxValue = 5;
        }
        // Could include: Required Resources, Safety Requirements, Checklists
    }

    keys
    {
        key(PK; "Code") { Clustered = true; }
    }
}
```

**Then add procedure to apply template**:
```al
// In ProjectManagement codeunit
procedure ApplyTaskTemplate(var JobTask: Record "Job Task"; TemplateCode: Code[20])
var
    TaskTemplate: Record "Task Template";
begin
    if not TaskTemplate.Get(TemplateCode) then
        Error('Template %1 not found', TemplateCode);

    JobTask."Task Template Code" := TemplateCode;
    if JobTask.Description = '' then
        JobTask.Description := TaskTemplate.Description;
    JobTask."Conservation Context" := TaskTemplate."Conservation Context";
    // Apply other template fields...
end;
```

**Pros**:
- Completes the feature
- Enables task reuse and standardization
- Aligns with conservation project needs (recurring task types)
- Standard AL template pattern

**Cons**:
- Moderate effort (6-8 hours)
- Need to define what fields belong in template
- Requires business input on template content

---

**Option B: Remove Template Code Field**
Delete field 82010 from JobTask.TableExt.al since it's not used.

**Pros**:
- Quick fix (30 minutes)
- Removes non-functional field

**Cons**:
- **BREAKING CHANGE** - If any data exists in this field, it will be lost
- Loses potential value of template feature
- May confuse users if they were expecting this feature

---

**Option C: Keep as Freetext for Now**
Leave field as-is without TableRelation, document as "notes" field for template association.

**Pros**:
- No effort
- Backward compatible

**Cons**:
- Misleading field name
- No validation
- No actual template functionality

---

#### Business Questions 💼
1. **Are task templates needed for conservation projects?** If yes, what standard tasks recur?
   - Example: "Species Assessment", "Habitat Restoration", "Facility Inspection"

2. **What should templates contain?**
   - Just description and context?
   - Duration estimates, required resources, safety requirements?
   - Checklists or quality checkpoints?

3. **How would templates be used?**
   - Auto-create tasks from template when creating project?
   - User manually applies template to task?
   - Templates tied to project types/conservation areas?

#### Files to Create/Modify

**Option A - Create**:
- `NimbusExhibition/src/Project/TaskTemplate.Table.al`
- `NimbusExhibition/src/Project/TaskTemplateList.Page.al`
- `NimbusExhibition/src/Project/TaskTemplateCard.Page.al`

**Option A - Modify**:
- `JobTask.TableExt.al` - Add TableRelation:
  ```al
  field(82010; "Task Template Code"; Code[20])
  {
      Caption = 'Task Template Code';
      TableRelation = "Task Template";
      trigger OnValidate()
      begin
          if "Task Template Code" <> '' then
              ApplyTaskTemplate(Rec, "Task Template Code");
      end;
  }
  ```
- `ProjectManagement.Codeunit.al` - Add ApplyTaskTemplate procedure
- `ServiceProjectCard.PageExt.al` - Add action to apply template

**Option B - Modify**:
- `JobTask.TableExt.al` - Remove field (BREAKING)

#### Recommendation
**Option A** if task standardization is valuable for conservation projects. Otherwise **Option B** to remove technical debt.

**Decision Point**: Requires business stakeholder input on whether task templates provide value.

**Estimated Effort**: 6-8 hours (Option A) or 30 minutes (Option B)

---

### Item 10b-003: Broadcasting Setup Table (RiniMultiRealmSportsBroadcasting) 🔒🔗
**Status**: Missing Table - Causes 9 Magic Numbers
**Priority**: CRITICAL
**Effort**: 4-6 hours
**Risk**: MEDIUM (new table, affects existing logic)

#### Current State
- **Files Affected**:
  - `RiniMultiRealmSportsBroadcasting/src/Narrative/NarrativeTracker.Codeunit.al` - 6 magic numbers
  - `RiniMultiRealmSportsBroadcasting/src/Narrative/FanEngagementMetric.Table.al` - 5 magic numbers
  - Referenced in Communication module review as root cause

- **Problem**: **9 hardcoded business rule thresholds** scattered across module:

**Rivalry Detection Thresholds** (NarrativeTracker.Codeunit.al lines 40-59):
1. Line 44: `if MatchCount < 3` - Minimum 3 matchups required
2. Line 50: `if AvgScoreDiff > 10` - Max 10 point differential
3. Line 56: `if FanEngagement < 150` - Minimum 150% engagement

**Trending Score Weights** (FanEngagementMetric.Table.al lines 138-150):
4. Line 144: `* 40` - Attendance weight 40%
5. Line 146: `* 30` - Broadcast views weight 30%
6. Line 147: `* 20` - Social mentions weight 20%
7. Line 148: `* 10` - Merchandise weight 10%
8. Line 150: `> 150` - Peak threshold 150

**Promotional Priorities** (NarrativeTracker.Codeunit.al lines 143, 188):
9. Line 143: `"Promotional Priority" := 7;` - Rivalry default priority
10. Line 188: `"Promotional Priority" := 8;` - Milestone default priority

- **Review Reference**: `.docs/Reviewing/ByModule/RiniMultiRealmSportsBroadcasting-Narrative.md` lines 99-130, 232-269

#### Root Cause
No setup table exists for configurable broadcasting business rules. All thresholds are hardcoded in business logic.

#### Impact
- **Cannot configure** rivalry criteria per customer requirements
- **Cannot adjust** engagement scoring algorithm without code changes
- **Blocks customization** for different sports/regions (e.g., Dwarven tournaments may use different thresholds than multi-realm events)

#### Proposed Solution

**Create Broadcasting Setup Table** (Singleton Pattern):
```al
table 55099 "Broadcasting Setup"
{
    Caption = 'Broadcasting Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }

        // Rivalry Detection Thresholds
        field(10; "Min Rivalry Matchups"; Integer)
        {
            Caption = 'Minimum Rivalry Matchups';
            InitValue = 3;
            MinValue = 1;
            ToolTip = 'Minimum number of matchups required to detect a rivalry pattern.';
        }
        field(11; "Max Rivalry Score Diff"; Decimal)
        {
            Caption = 'Maximum Rivalry Score Differential';
            InitValue = 10;
            MinValue = 0;
            ToolTip = 'Maximum average score differential for competitive rivalry (points).';
        }
        field(12; "Min Rivalry Engagement %"; Decimal)
        {
            Caption = 'Minimum Rivalry Engagement %';
            InitValue = 150;
            MinValue = 100;
            ToolTip = 'Minimum fan engagement percentage to qualify as rivalry (100 = baseline).';
        }

        // Trending Score Weights (Must sum to 100)
        field(20; "Attendance Weight %"; Decimal)
        {
            Caption = 'Attendance Weight %';
            InitValue = 40;
            MinValue = 0;
            MaxValue = 100;
            trigger OnValidate()
            begin
                ValidateWeightSum();
            end;
        }
        field(21; "Broadcast Views Weight %"; Decimal)
        {
            Caption = 'Broadcast Views Weight %';
            InitValue = 30;
            MinValue = 0;
            MaxValue = 100;
            trigger OnValidate()
            begin
                ValidateWeightSum();
            end;
        }
        field(22; "Social Mentions Weight %"; Decimal)
        {
            Caption = 'Social Mentions Weight %';
            InitValue = 20;
            MinValue = 0;
            MaxValue = 100;
            trigger OnValidate()
            begin
                ValidateWeightSum();
            end;
        }
        field(23; "Merchandise Weight %"; Decimal)
        {
            Caption = 'Merchandise Weight %';
            InitValue = 10;
            MinValue = 0;
            MaxValue = 100;
            trigger OnValidate()
            begin
                ValidateWeightSum();
            end;
        }
        field(24; "Peak Trending Threshold"; Decimal)
        {
            Caption = 'Peak Trending Threshold';
            InitValue = 150;
            MinValue = 100;
            ToolTip = 'Trending score threshold to mark narrative as "Peak" (100 = baseline).';
        }

        // Promotional Priorities
        field(30; "Default Rivalry Priority"; Integer)
        {
            Caption = 'Default Rivalry Priority';
            InitValue = 7;
            MinValue = 1;
            MaxValue = 10;
        }
        field(31; "Default Milestone Priority"; Integer)
        {
            Caption = 'Default Milestone Priority';
            InitValue = 8;
            MinValue = 1;
            MaxValue = 10;
        }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }

    local procedure ValidateWeightSum()
    var
        TotalWeight: Decimal;
    begin
        TotalWeight := "Attendance Weight %" + "Broadcast Views Weight %" +
                       "Social Mentions Weight %" + "Merchandise Weight %";
        if TotalWeight <> 100 then
            Error('Trending weights must sum to 100%%. Current total: %1%%', TotalWeight);
    end;
}
```

**Setup Page**:
```al
page 55099 "Broadcasting Setup"
{
    PageType = Card;
    SourceTable = "Broadcasting Setup";
    Caption = 'Broadcasting Setup';
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(RivalryDetection)
            {
                Caption = 'Rivalry Detection';
                field("Min Rivalry Matchups"; Rec."Min Rivalry Matchups") { }
                field("Max Rivalry Score Diff"; Rec."Max Rivalry Score Diff") { }
                field("Min Rivalry Engagement %"; Rec."Min Rivalry Engagement %") { }
            }
            group(TrendingScores)
            {
                Caption = 'Trending Score Calculation';
                field("Attendance Weight %"; Rec."Attendance Weight %") { }
                field("Broadcast Views Weight %"; Rec."Broadcast Views Weight %") { }
                field("Social Mentions Weight %"; Rec."Social Mentions Weight %") { }
                field("Merchandise Weight %"; Rec."Merchandise Weight %") { }
                field("Peak Trending Threshold"; Rec."Peak Trending Threshold") { }
            }
            group(Promotional)
            {
                Caption = 'Promotional Priorities';
                field("Default Rivalry Priority"; Rec."Default Rivalry Priority") { }
                field("Default Milestone Priority"; Rec."Default Milestone Priority") { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
```

#### Files to Create/Modify

**Create**:
- `RiniMultiRealmSportsBroadcasting/src/Setup/BroadcastingSetup.Table.al`
- `RiniMultiRealmSportsBroadcasting/src/Setup/BroadcastingSetup.Page.al`

**Modify**:
- `NarrativeTracker.Codeunit.al` - Replace all 6 hardcoded values:
  ```al
  local procedure CheckRivalryPattern(Fighter1Code: Code[20]; Fighter2Code: Code[20]): Boolean
  var
      BroadcastingSetup: Record "Broadcasting Setup";
      MatchCount: Integer;
      AvgScoreDiff: Decimal;
      FanEngagement: Decimal;
  begin
      BroadcastingSetup.Get(); // Get singleton setup record

      MatchCount := GetMatchupCount(Fighter1Code, Fighter2Code);
      if MatchCount < BroadcastingSetup."Min Rivalry Matchups" then
          exit(false);

      AvgScoreDiff := GetAverageScoreDifferential(Fighter1Code, Fighter2Code);
      if AvgScoreDiff > BroadcastingSetup."Max Rivalry Score Diff" then
          exit(false);

      FanEngagement := GetMatchupFanEngagement(Fighter1Code, Fighter2Code);
      if FanEngagement < BroadcastingSetup."Min Rivalry Engagement %" then
          exit(false);

      exit(true);
  end;
  ```

- `FanEngagementMetric.Table.al` - Replace CalculateTrendingScore hardcoded weights:
  ```al
  local procedure CalculateTrendingScore()
  var
      BroadcastingSetup: Record "Broadcasting Setup";
  begin
      BroadcastingSetup.Get();

      "Trending Score" := 0;

      if "Baseline Attendance" > 0 then
          "Trending Score" += ("Attendance Count" / "Baseline Attendance") *
                              BroadcastingSetup."Attendance Weight %";

      "Trending Score" += ("Broadcast Views" / 100) * BroadcastingSetup."Broadcast Views Weight %";
      "Trending Score" += ("Social Mentions" / 10) * BroadcastingSetup."Social Mentions Weight %";
      "Trending Score" += ("Merchandise Sales" / 1000) * BroadcastingSetup."Merchandise Weight %";

      "Is Peak" := "Trending Score" > BroadcastingSetup."Peak Trending Threshold";
  end;
  ```

#### Dependencies
- **Blocks**: Phase 10a magic number fixes for Broadcasting module
- **Required By**: Narrative module production readiness
- **Impacts**: All 9 magic number locations must be updated simultaneously

#### Recommendation
**CRITICAL** - Must implement. This is the root cause of non-configurable business rules across the entire Broadcasting extension. Setup table is standard BC pattern and low risk.

**Estimated Effort**: 4 hours implementation + 1 hour testing + 1 hour documentation = 6 hours total

---

### Item 10b-004: Event Broadcast Recipient Junction Table 🔗
**Status**: Missing Table - Text Field Antipattern
**Priority**: MEDIUM
**Effort**: 3-4 hours
**Risk**: MEDIUM (schema change, may have existing data)

#### Current State
- **Files Affected**:
  - `RiniMultiRealmSportsBroadcasting/src/Integration/EventHeader.TableExt.al`
  - Field 55201 "Broadcast Distribution List" - Text[250] with comma-separated city codes

- **Problem**:
  - "Broadcast Distribution List" stores comma-separated city codes like "VALKA,MARROW,TIDEWATCH"
  - **Cannot query** which events broadcast to specific city
  - **No validation** - can enter invalid city codes
  - **Limited capacity** - Text[250] limits number of cities
  - **Data integrity issues** - typos, inconsistent formatting (spaces, case)

- **Review Reference**: `.docs/Reviewing/ByModule/RiniMultiRealmSportsBroadcasting-Integration.md` line 89

#### Root Cause
Used Text field for list instead of proper junction table pattern.

#### Proposed Solutions

**Option A: Create Junction Table (Recommended)**
```al
table 55202 "Event Broadcast Recipient"
{
    Caption = 'Event Broadcast Recipient';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "Event Header"."No.";
        }
        field(2; "City Code"; Code[20])
        {
            Caption = 'City Code';
            TableRelation = City;
        }
        field(10; "Broadcast Channel"; Code[20])
        {
            Caption = 'Broadcast Channel';
            // Optional: Track which channel broadcasts to this city
        }
        field(20; "Target Viewership"; Integer)
        {
            Caption = 'Target Viewership';
            // Optional: Expected audience size for this city
        }
    }

    keys
    {
        key(PK; "Event No.", "City Code") { Clustered = true; }
        key(ByCity; "City Code", "Event No.")
        {
            // Query all events broadcast to a city
        }
    }
}
```

**Then add helper procedures**:
```al
// In Event Header or new codeunit
procedure AddBroadcastRecipient(EventNo: Code[20]; CityCode: Code[20])
var
    BroadcastRecipient: Record "Event Broadcast Recipient";
begin
    if not BroadcastRecipient.Get(EventNo, CityCode) then begin
        BroadcastRecipient.Init();
        BroadcastRecipient."Event No." := EventNo;
        BroadcastRecipient."City Code" := CityCode;
        BroadcastRecipient.Insert();
    end;
end;

procedure GetBroadcastCities(EventNo: Code[20]): List of [Code[20]]
var
    BroadcastRecipient: Record "Event Broadcast Recipient";
    Cities: List of [Code[20]];
begin
    BroadcastRecipient.SetRange("Event No.", EventNo);
    if BroadcastRecipient.FindSet() then
        repeat
            Cities.Add(BroadcastRecipient."City Code");
        until BroadcastRecipient.Next() = 0;
    exit(Cities);
end;
```

**Pros**:
- Proper normalized data structure
- Queryable - can find all events for a city
- Validated - TableRelation ensures city exists
- Unlimited recipients
- Enables additional metadata per recipient

**Cons**:
- Requires data migration from existing comma-separated values
- More tables to manage
- Slightly more complex UI (need subpage on Event Card)

---

**Option B: Keep Text Field, Add Validation**
Add OnValidate trigger to parse and validate city codes.

**Pros**:
- No schema change
- No data migration

**Cons**:
- Still limited to 250 characters
- Still not queryable
- Technical debt remains
- Validation trigger adds complexity

---

**Option C: Increase Text Field Size**
Change from Text[250] to Text[2048] or larger.

**Pros**:
- Simple change
- No data migration issues

**Cons**:
- Doesn't solve any of the fundamental problems
- Makes the antipattern worse

---

#### Data Migration Consideration

If Option A chosen, need migration logic:
```al
// In upgrade codeunit
procedure MigrateBroadcastDistributionList()
var
    EventHeader: Record "Event Header";
    CityList: List of [Text];
    CityCode: Text;
begin
    EventHeader.SetFilter("Broadcast Distribution List", '<>%1', '');
    if EventHeader.FindSet(true) then
        repeat
            CityList := EventHeader."Broadcast Distribution List".Split(',');
            foreach CityCode in CityList do begin
                CityCode := CityCode.Trim(); // Remove spaces
                if CityCode <> '' then
                    AddBroadcastRecipient(EventHeader."No.", CopyStr(CityCode, 1, 20));
            end;
            // Optionally clear old field after migration
            Clear(EventHeader."Broadcast Distribution List");
            EventHeader.Modify();
        until EventHeader.Next() = 0;
end;
```

#### Files to Create/Modify

**Option A - Create**:
- `RiniMultiRealmSportsBroadcasting/src/Integration/EventBroadcastRecipient.Table.al`
- `RiniMultiRealmSportsBroadcasting/src/Integration/EventBroadcastRecipients.Page.al` (ListPart for Event Card)

**Option A - Modify**:
- `EventHeader.TableExt.al` - Consider deprecating Text field or make it calculated for backward compatibility:
  ```al
  field(55201; "Broadcast Distribution List"; Text[250])
  {
      Caption = 'Broadcast Distribution List';
      FieldClass = FlowField;
      CalcFormula = /* Concatenate city codes from junction table */;
      Editable = false;
      // Or mark as ObsoleteState = Pending for future removal
  }
  ```
- Add subpage to Event Card showing broadcast recipients
- Create upgrade codeunit for data migration

#### Recommendation
**Option A** - Junction table is the correct data model. The migration is straightforward, and the benefits (queryability, validation, unlimited recipients) far outweigh the one-time migration effort.

**Estimated Effort**: 3-4 hours (including migration logic)

---

### Item 10b-005: Medical Clearance Restricted Arena Junction Table
**Status**: Missing Table - Comma-Separated Antipattern
**Priority**: LOW
**Effort**: 2-3 hours
**Risk**: LOW (rarely used field)

#### Current State
- **Files Affected**:
  - `RiniFighterProgressionAnalytics/src/HealthInjury/MedicalClearance.Table.al`
  - Field "Restricted Arena Codes" - Text[250] with comma-separated arena codes

- **Problem**:
  - Stores comma-separated values like "VOLCANIC,AQUATIC,DESERT"
  - Cannot query "which fighters are restricted from this arena?"
  - Cannot validate arena codes exist
  - Limited to 250 characters

- **Review Reference**: `.docs/Reviewing/ByModule/RiniFighterProgressionAnalytics-HealthInjury.md` lines 268, 284, 293

#### Proposed Solutions

**Option A: Create Junction Table**
```al
table 54XXX "Clearance Arena Restriction"
{
    Caption = 'Medical Clearance Arena Restriction';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Clearance No."; Code[20])
        {
            TableRelation = "Medical Clearance"."Clearance No.";
        }
        field(2; "Arena Code"; Code[20])
        {
            TableRelation = "Arena Profile"."Arena Code";
        }
        field(10; "Restriction Reason"; Text[100])
        {
            // Why this arena is restricted (e.g., "High impact", "Altitude")
        }
    }

    keys
    {
        key(PK; "Clearance No.", "Arena Code") { Clustered = true; }
        key(ByArena; "Arena Code") { }
    }
}
```

**Pros**:
- Proper data model
- Queryable
- Validated

**Cons**:
- Another junction table to manage
- Low business value (field rarely populated)

---

**Option B: Keep Text Field**
Given low usage, keep as-is and just document the limitation.

**Pros**:
- No effort
- Field is rarely used anyway

**Cons**:
- Technical debt
- Inconsistent with other junction tables if created

---

#### Recommendation
**Option B** unless other junction tables are being created (like 10b-004). If doing junction table refactoring, include this one for consistency. Otherwise, defer due to low business value.

**Estimated Effort**: 2-3 hours (if included in broader junction table refactoring)

---

### Item 10b-006: Season Table (RiniMultiRealmSportsBroadcasting)
**Status**: Missing Table - Text Field Misuse
**Priority**: LOW
**Effort**: 4-5 hours
**Risk**: LOW (affects reporting only)

#### Current State
- **Files Affected**:
  - `RiniDimensionalTournamentBrackets/src/Structure/TournamentTemplate.Table.al`
  - `RiniDimensionalTournamentBrackets/src/Structure/EventHeader.TableExt.al` (field "Season Code")
  - "Season Code" fields exist but no Season master table

- **Problem**:
  - Season Code is Text[20] with no validation or structure
  - Cannot track season metadata (start date, end date, status, rules)
  - Cannot report by season effectively
  - No season-level configuration

- **Review Reference**: `.docs/Reviewing/ByModule/RiniDimensionalTournamentBrackets-Structure.md` lines 29-36

#### Proposed Solutions

**Option A: Create Season Master Table**
```al
table 53XXX "Season"
{
    Caption = 'Season';
    DataClassification = CustomerContent;
    LookupPageId = "Season List";
    DrillDownPageId = "Season List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Season Code';
            NotBlank = true;
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
        }
        field(10; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(11; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(20; "Status"; Enum "Season Status")
        {
            Caption = 'Status';
            // Upcoming, Active, Completed, Archived
        }
        field(30; "Tournament Format"; Code[20])
        {
            Caption = 'Default Tournament Format';
        }
    }

    keys
    {
        key(PK; "Code") { Clustered = true; }
        key(ByDate; "Start Date", Status) { }
    }
}
```

**Pros**:
- Proper season management
- Can track active season vs historical
- Enables season-level reporting and analytics
- Foundation for season-based business rules

**Cons**:
- Another master table
- Need to update all season code references to use TableRelation
- Moderate effort

---

**Option B: Keep Text Field**
Season is just a grouping label, not critical infrastructure.

**Pros**:
- No effort
- Seasons work well enough as freetext

**Cons**:
- No structure
- Cannot build season-based features

---

#### Business Question 💼
**How important is season management?**
- If seasons drive league rankings, prize structures, narrative arcs → Create table
- If seasons are just labels for grouping → Keep text field

#### Recommendation
**Option B** for now unless season-based features are needed (season rankings, season awards, season-specific rules). Can always add later if requirements emerge.

**Estimated Effort**: 4-5 hours (Option A)

---

### Item 10b-007: Patron Classification Master Table
**Status**: Missing Table - Should Be Enum or Lookup Table
**Priority**: MEDIUM
**Effort**: 3-4 hours
**Risk**: MEDIUM (affects CRM logic)

#### Current State
- **Files Affected**:
  - `NimbusExhibition/src/Setup/ExhibitionSetup.Table.al` (field 40 "Default Patron Classification" - Text[50])
  - `NimbusExhibition/src/CRM/Contact.TableExt.al` (field 82001 "Patron Classification" - Text[50])
  - `NimbusExhibition/src/CRM/CRMManager.Codeunit.al` (lines 51, 56, 61, 65 - hardcoded text values)

- **Problem**:
  - Patron Classification uses hardcoded Text values: 'Major Patron', 'Supporting Patron', 'Contributing Patron', 'General Patron'
  - **No enum, no lookup table, no validation**
  - Tier calculation returns 'Standard' but Contact field uses different values (line 39 notes 'Bronze' inconsistency)
  - Cannot extend with custom patron tiers

- **Review References**:
  - `.docs/Reviewing/ByModule/NimbusExhibition-CRM.md` lines 18-29
  - `.docs/Reviewing/ByModule/NimbusExhibition-Setup.md` line 120

#### Root Cause
Mixed use of Text fields for classifications instead of standardized enum or lookup table.

#### Proposed Solutions

**Option A: Create Extensible Enum (Recommended)**
```al
enum 82001 "Patron Classification"
{
    Extensible = true;

    value(0; "General Patron") { Caption = 'General Patron'; }
    value(1; "Contributing Patron") { Caption = 'Contributing Patron'; }
    value(2; "Supporting Patron") { Caption = 'Supporting Patron'; }
    value(3; "Major Patron") { Caption = 'Major Patron'; }
}
```

Then update Contact and Setup fields:
```al
// In Contact.TableExt.al
field(82001; "Patron Classification"; Enum "Patron Classification")
{
    Caption = 'Patron Classification';
    DataClassification = CustomerContent;
}

// In ExhibitionSetup.Table.al
field(40; "Default Patron Classification"; Enum "Patron Classification")
{
    Caption = 'Default Patron Classification';
    InitValue = "General Patron";
}
```

**Pros**:
- Standard AL pattern
- Type-safe - no typos
- Extensible - PTEs can add custom classifications
- No validation needed
- Compilation enforces correctness

**Cons**:
- **BREAKING CHANGE** - Field type change from Text to Enum
- Need data migration from text values to enum values
- May conflict with existing CRM tier logic

---

**Option B: Create Lookup Table**
```al
table 82002 "Patron Classification"
{
    Caption = 'Patron Classification';
    DataClassification = CustomerContent;
    LookupPageId = "Patron Classification List";

    fields
    {
        field(1; "Code"; Code[20]) { Caption = 'Code'; NotBlank = true; }
        field(2; "Description"; Text[100]) { Caption = 'Description'; }
        field(10; "Min Event Attendance"; Integer) { Caption = 'Minimum Event Attendance'; }
        field(11; "Min Donation Amount"; Decimal) { Caption = 'Minimum Donation Amount'; }
        field(20; "Priority Level"; Integer) { Caption = 'Priority Level'; }
    }

    keys
    {
        key(PK; "Code") { Clustered = true; }
        key(ByPriority; "Priority Level") { }
    }
}
```

**Pros**:
- Most flexible - user can add/modify classifications
- Can store tier threshold rules in table (eliminates magic numbers!)
- Can include additional metadata (colors, icons, benefits)
- No code changes to add new tiers

**Cons**:
- More complex than enum
- Need UI (List/Card pages)
- User can delete tiers causing referential integrity issues
- More effort

---

**Option C: Keep Text, Add Validation**
Add validation trigger to limit to known values.

**Pros**:
- No schema change
- Backward compatible

**Cons**:
- Doesn't solve root problem
- Still hardcoded values, just in validation instead of business logic

---

#### Data Migration Consideration

**Option A** requires mapping text to enum:
```al
// Upgrade codeunit
procedure MigratePatronClassification()
var
    Contact: Record Contact;
    OldValue: Text[50];
begin
    // Would need to use temporary table or external processing
    // because field type changed
    // Complex migration - may need custom script
end;
```

**Option B** requires creating records:
```al
procedure SetupPatronClassifications()
var
    PatronClassification: Record "Patron Classification";
begin
    InsertClassification('GENERAL', 'General Patron', 0, 0, 1);
    InsertClassification('CONTRIBUTING', 'Contributing Patron', 3, 1000, 2);
    InsertClassification('SUPPORTING', 'Supporting Patron', 5, 5000, 3);
    InsertClassification('MAJOR', 'Major Patron', 10, 10000, 4);
end;
```

#### Alignment with Tier Logic

Current CRM tier calculation (CalculateRelationshipTier) returns:
- 'Platinum' (10+ events, 10000+ donations)
- 'Gold' (5+ events, 5000+ donations)
- 'Silver' (3+ events, 1000+ donations)
- 'Standard' (default)

But Contact has Option field "Relationship Tier" with values Bronze/Silver/Gold/Platinum.

**There's a mismatch**:
- Tier calculation logic: Standard/Silver/Gold/Platinum
- Patron Classification logic: General/Contributing/Supporting/Major

**Question**: Are these the same concept or different? 💼
- **Same**: Consolidate to one enum, map patron classification to tier
- **Different**: Keep separate but clarify relationship

#### Files to Create/Modify

**Option A - Create**:
- `NimbusExhibition/src/CRM/PatronClassification.Enum.al`

**Option A - Modify**:
- `Contact.TableExt.al` - Change field type (BREAKING)
- `ExhibitionSetup.Table.al` - Change field type (BREAKING)
- `CRMManager.Codeunit.al` - Update all text comparisons to enum comparisons
- Create upgrade codeunit for migration

**Option B - Create**:
- `NimbusExhibition/src/CRM/PatronClassification.Table.al`
- `NimbusExhibition/src/CRM/PatronClassificationList.Page.al`
- `NimbusExhibition/src/CRM/PatronClassificationCard.Page.al`

**Option B - Modify**:
- `Contact.TableExt.al` - Add TableRelation
- `ExhibitionSetup.Table.al` - Add TableRelation
- `CRMManager.Codeunit.al` - Read tier thresholds from table

#### Recommendation
**Option B** - Lookup table is more powerful and can replace the magic number thresholds (Item 10b-009). Two birds, one stone.

If that's too much effort, **Option A** - Enum as a simpler first step, then enhance with threshold configuration later.

**Estimated Effort**: 3-4 hours (Option A) or 6-8 hours (Option B with threshold integration)

---

### Item 10b-008: Communication Protocol Master Table
**Status**: Missing Pages - Table Exists But Not Usable
**Priority**: MEDIUM
**Effort**: 2-3 hours
**Risk**: LOW (table exists, just needs UI)

#### Current State
- **Files Affected**:
  - `NimbusCoreFoundation/src/Communication/CommunicationProtocol.Table.al` (exists)
  - **No List page**
  - **No Card page**

- **Problem**:
  - Table exists with proper structure
  - Users cannot view or manage protocols through UI
  - Protocol records must be created via code or external tools

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusCoreFoundation-Communication.md` line 184

#### Proposed Solution

Create standard List and Card pages:
```al
page 80030 "Communication Protocol List"
{
    PageType = List;
    SourceTable = "Communication Protocol";
    Caption = 'Communication Protocols';
    CardPageId = "Communication Protocol Card";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Protocols)
            {
                field("Code"; Rec."Code") { }
                field(Description; Rec.Description) { }
                field("Protocol Type"; Rec."Protocol Type") { }
                field("Priority Level"; Rec."Priority Level") { }
                field("Timeout (ms)"; Rec."Timeout (ms)") { }
                field(Active; Rec.Active) { }
            }
        }
    }
}

page 80031 "Communication Protocol Card"
{
    PageType = Card;
    SourceTable = "Communication Protocol";
    Caption = 'Communication Protocol';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Code"; Rec."Code") { }
                field(Description; Rec.Description) { }
                field("Protocol Type"; Rec."Protocol Type") { }
            }
            group(Settings)
            {
                field("Priority Level"; Rec."Priority Level") { }
                field("Timeout (ms)"; Rec."Timeout (ms)") { }
                field("Retry Count"; Rec."Retry Count") { }
                field("Retry Delay (ms)"; Rec."Retry Delay (ms)") { }
            }
            group(Status)
            {
                field(Active; Rec.Active) { }
                field("Last Used Date"; Rec."Last Used Date") { }
            }
        }
    }
}
```

#### Files to Create
- `NimbusCoreFoundation/src/Communication/CommunicationProtocolList.Page.al`
- `NimbusCoreFoundation/src/Communication/CommunicationProtocolCard.Page.al`

#### Recommendation
**Implement** - Simple pages, standard BC pattern. Low risk, high usability value.

**Estimated Effort**: 2-3 hours

---

## Category 2: Complex Enum Conversions

### Item 10b-009: Patron Classification Tier Thresholds 💼
**Status**: Hardcoded Magic Numbers - Business Logic Decision
**Priority**: HIGH
**Effort**: Included in Item 10b-007
**Risk**: MEDIUM (affects CRM calculations)

#### Current State
- **Files Affected**:
  - `NimbusExhibition/src/CRM/CRMManager.Codeunit.al` (lines 23, 27, 31)

- **Problem**: **Hardcoded tier thresholds in CalculateRelationshipTier**:
  - Line 23: `if (EventCount >= 10) and (TotalDonations >= 10000)` → Platinum
  - Line 27: `if (EventCount >= 5) and (TotalDonations >= 5000)` → Gold
  - Line 31: `if (EventCount >= 3) and (TotalDonations >= 1000)` → Silver
  - Default: 'Standard'

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusExhibition-CRM.md` lines 32-36

#### Root Cause
Business rules hardcoded in procedure instead of configuration.

#### Proposed Solutions

**Option A: Store Thresholds in ExhibitionSetup (Simple)**
Add fields to ExhibitionSetup table:
```al
// In ExhibitionSetup.Table.al
field(50; "Platinum Event Threshold"; Integer) { InitValue = 10; }
field(51; "Platinum Donation Threshold"; Decimal) { InitValue = 10000; }
field(52; "Gold Event Threshold"; Integer) { InitValue = 5; }
field(53; "Gold Donation Threshold"; Decimal) { InitValue = 5000; }
field(54; "Silver Event Threshold"; Integer) { InitValue = 3; }
field(55; "Silver Donation Threshold"; Decimal) { InitValue = 1000; }
```

**Pros**:
- Simple, one table
- Easy to implement

**Cons**:
- Fixed number of tiers
- Not extensible if add new tier

---

**Option B: Use Patron Classification Table with Thresholds (Better)**
This is **Option B from Item 10b-007**. Store thresholds in the Patron Classification table itself.

**Pros**:
- One solution for both problems
- Fully flexible - any number of tiers
- User can add custom tiers
- Thresholds live with classification data

**Cons**:
- More complex initial implementation

---

**Option C: Keep Hardcoded, Make Constants**
```al
const
    PlatinumEventThreshold = 10;
    PlatinumDonationThreshold = 10000;
    GoldEventThreshold = 5;
    GoldDonationThreshold = 5000;
    SilverEventThreshold = 3;
    SilverDonationThreshold = 1000;
```

**Pros**:
- Minimal change
- Better than magic numbers

**Cons**:
- Still requires code change to adjust thresholds
- Not configurable by users

---

#### Business Questions 💼
1. **Should tier thresholds be user-configurable?** If yes → Option B. If no → Option A or C.
2. **Will tier definitions vary by customer?** (e.g., Museum vs Zoo vs Aquarium)
3. **Are thresholds expected to change frequently?** (annual adjustments)

#### Recommendation
**Option B** - Combine with Item 10b-007 to create Patron Classification table with threshold fields. Solves both problems elegantly.

If stakeholders say thresholds should not be user-configurable → **Option C** as quick fix.

**Estimated Effort**: Included in Item 10b-007 (6-8 hours total)

---

### Item 10b-010: Route Difficulty Standardization 🔗
**Status**: Dual Difficulty Systems - Architectural Conflict
**Priority**: CRITICAL
**Effort**: 6-8 hours
**Risk**: HIGH (breaking change, affects multiple modules)

#### Current State
- **Files Affected**:
  - `NimbusSupply/src/Route/RouteDifficultyLevel.Enum.al` - 4 values
  - `NimbusSupply/src/Route/RouteCalculationEngine.Codeunit.al` (lines 54-68)
  - `NimbusSupply/src/Logistics/ShippingCostCalculator.Codeunit.al` - references different enum
  - `BranMysticalRoutePlanning` extension also uses route difficulty

- **Problem**: **TWO INCOMPATIBLE DIFFICULTY SYSTEMS**:

**System 1** (RouteDifficultyLevel enum):
- Green (multiplier 1.0)
- Yellow (multiplier 1.3)
- Orange (multiplier 1.6)
- Red (multiplier 2.0)

**System 2** (referenced in Logistics, not found):
- Easy (multiplier 1.0)
- Moderate (multiplier 1.25)
- Difficult (multiplier 1.5)
- Hazardous (multiplier 2.0)
- Extreme (multiplier 2.5)

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusSupply-Route.md` lines 21-29

#### Root Cause
Code was likely copied from different module and not updated, OR an enum definition is missing, OR architectural design is incomplete.

#### Impact
- **Runtime errors** when ShippingCostCalculator tries to use non-existent enum values
- **Inconsistent difficulty ratings** between Route and Logistics modules
- **Cannot integrate** route planning features across modules

#### Proposed Solutions

**Option A: Standardize on 5-Level System (Recommended)**
Create comprehensive difficulty enum used by ALL modules:
```al
enum 80020 "Route Difficulty"
{
    Extensible = true;
    Caption = 'Route Difficulty';

    value(0; Easy)
    {
        Caption = 'Easy';
        Implementation = IRouteDifficulty = EasyDifficulty;
    }
    value(1; Moderate)
    {
        Caption = 'Moderate';
        Implementation = IRouteDifficulty = ModerateDifficulty;
    }
    value(2; Difficult)
    {
        Caption = 'Difficult';
        Implementation = IRouteDifficulty = DifficultDifficulty;
    }
    value(3; Hazardous)
    {
        Caption = 'Hazardous';
        Implementation = IRouteDifficulty = HazardousDifficulty;
    }
    value(4; Extreme)
    {
        Caption = 'Extreme';
        Implementation = IRouteDifficulty = ExtremeDifficulty;
    }
}

interface IRouteDifficulty
{
    procedure GetCostMultiplier(): Decimal;
    procedure GetColor(): Text;
}

// Implementations provide multipliers:
// Easy: 1.0
// Moderate: 1.25
// Difficult: 1.5
// Hazardous: 2.0
// Extreme: 2.5
```

**Pros**:
- Single source of truth
- More granular than 4-level system
- Interface pattern allows custom difficulty implementations
- Extensible for other modules (Bran's mystical routes, etc.)

**Cons**:
- **BREAKING CHANGE** - Existing routes with Green/Yellow/Orange/Red need migration
- Need to update Route, Logistics, and BranMysticalRoutePlanning modules
- High effort

---

**Option B: Map 4-Level to 5-Level**
Keep both enums, create mapping logic:
```al
procedure MapColorToLevel(ColorLevel: Enum "Route Difficulty Level"): Enum "Route Difficulty"
begin
    case ColorLevel of
        ColorLevel::Green: exit("Route Difficulty"::Easy);
        ColorLevel::Yellow: exit("Route Difficulty"::Moderate);
        ColorLevel::Orange: exit("Route Difficulty"::Difficult);
        ColorLevel::Red: exit("Route Difficulty"::Hazardous);
    end;
end;
```

**Pros**:
- Backward compatible
- Both systems continue to work

**Cons**:
- Technical debt - two enums for same concept
- Mapping logic adds complexity
- Doesn't solve root inconsistency

---

**Option C: Keep 4-Level, Fix Logistics**
Change Logistics module to use RouteDifficultyLevel enum.

**Pros**:
- Simpler than Option A
- Uses existing enum

**Cons**:
- 4-level system less granular
- Loses "Extreme" difficulty level
- May not meet all business needs

---

#### Business Questions 💼
1. **Is 5-level granularity needed?** Are there routes that are truly "Extreme" beyond "Hazardous"?
2. **What do the colors mean?** Are Green/Yellow/Orange/Red traffic light indicators, or do they have business meaning?
3. **Should difficulty affect pricing differently across modules?** Route planning vs shipping cost vs portal scheduling?

#### Migration Consideration

**Option A** requires data migration:
```al
procedure MigrateDifficultyLevels()
var
    RouteSegment: Record "Route Segment";
begin
    RouteSegment.SetFilter("Difficulty Level", '<>%1', RouteSegment."Difficulty Level"::" ");
    if RouteSegment.FindSet(true) then
        repeat
            case RouteSegment."Difficulty Level" of
                RouteSegment."Difficulty Level"::Green:
                    RouteSegment."Route Difficulty" := RouteSegment."Route Difficulty"::Easy;
                RouteSegment."Difficulty Level"::Yellow:
                    RouteSegment."Route Difficulty" := RouteSegment."Route Difficulty"::Moderate;
                RouteSegment."Difficulty Level"::Orange:
                    RouteSegment."Route Difficulty" := RouteSegment."Route Difficulty"::Difficult;
                RouteSegment."Difficulty Level"::Red:
                    RouteSegment."Route Difficulty" := RouteSegment."Route Difficulty"::Hazardous;
            end;
            RouteSegment.Modify();
        until RouteSegment.Next() = 0;
end;
```

#### Files to Create/Modify

**Option A - Create**:
- `NimbusCoreFoundation/src/Geographic/RouteDifficulty.Enum.al` (move to shared location)
- `NimbusCoreFoundation/src/Geographic/IRouteDifficulty.Interface.al`
- Implementations for each difficulty level

**Option A - Modify**:
- `NimbusSupply/src/Route/RouteSegment.Table.al` - Change difficulty field type
- `NimbusSupply/src/Route/RouteCalculationEngine.Codeunit.al` - Update logic
- `NimbusSupply/src/Logistics/ShippingCostCalculator.Codeunit.al` - Use new enum
- `BranMysticalRoutePlanning` - Update references
- Create upgrade codeunit for migration

#### Cross-Module Impact 🔗
This decision affects:
- NimbusSupply (Route, Logistics, Orders modules)
- BranMysticalRoutePlanning
- RiniFighterProgressionAnalytics (Career Transition module references route difficulty)
- DelyraPortalShopManagement (Transfer scheduling)

**All modules must be updated simultaneously to avoid runtime errors.**

#### Recommendation
**Option A** - Bite the bullet and standardize on 5-level system. This is a foundational enum used across many modules. Getting it right now prevents future pain.

Migration is straightforward (Green→Easy, Yellow→Moderate, Orange→Difficult, Red→Hazardous).

**Estimated Effort**: 6-8 hours (enum creation, migration logic, update 4 modules, testing)

---

### Item 10b-011: Convert 40+ Option Fields to Extensible Enums
**Status**: Systematic Refactoring - Large Scale
**Priority**: MEDIUM
**Effort**: 20-30 hours (highly automated)
**Risk**: MEDIUM (breaking changes, but systematic)

#### Current State
- **Files Affected**: ~40 tables across all extensions have Option fields that should be Enums

- **Examples from Reviews**:
  - `Milestone Status` - ProjectMilestone.Table.al (Pending, In Progress, Completed, Overdue)
  - `Task Approval Status` - JobTask.TableExt.al (Pending, Approved, Rejected)
  - `Skill Level` - GuildCertification.Table.al (Apprentice, Journeyman, Master, Grandmaster)
  - `Protocol Type` - CommunicationProtocol.Table.al
  - `Rule Type` - CommerceRule.Table.al
  - `Risk Level` - TradeRelationship.Table.al
  - `Bracket Format` - TournamentTemplate.Table.al (Single, Double, Round Robin)
  - `Zone Type` - Warehouse zone
  - `Shipping Priority` - Sales Order
  - Many more...

- **Review References**: Found in 70+ review files (see Grep results)

#### Root Cause
Older AL pattern (Option) used instead of modern pattern (Extensible Enum).

#### Impact
- **PTEs cannot extend** - Option fields are closed for extension
- **Inconsistent architecture** - Mix of Enums and Options across codebase
- **Future refactoring debt** - Will have to change eventually for extensibility

#### Proposed Approach

**Phase 1: Inventory and Prioritize (3-4 hours)**
1. Create comprehensive list of all Option fields (use Grep tool)
2. Categorize by module
3. Identify dependencies (which Options are used in multiple places)
4. Prioritize:
   - **HIGH**: Options used across multiple modules (Route Difficulty, etc.)
   - **MEDIUM**: Options used by business logic/calculations
   - **LOW**: Options used only for display/filtering

**Phase 2: Create Enums (8-10 hours)**
For each Option field:
1. Create corresponding Enum file
2. Mark `Extensible = true`
3. Copy option values to enum values
4. Maintain same captions

**Phase 3: Update Table Fields (6-8 hours)**
1. Change field type from Option to Enum
2. Update any OnValidate triggers
3. Update related code that references the field

**Phase 4: Testing (3-4 hours)**
1. Compile all modules
2. Smoke test major scenarios
3. Verify enum extensibility

#### Example Conversion

**Before**:
```al
field(44; Status; Option)
{
    Caption = 'Status';
    OptionMembers = Pending,"In Progress",Completed,Overdue;
    OptionCaption = 'Pending,In Progress,Completed,Overdue';
}
```

**After**:
```al
// Create MilestoneStatus.Enum.al
enum 82032 "Milestone Status"
{
    Extensible = true;
    Caption = 'Milestone Status';

    value(0; Pending) { Caption = 'Pending'; }
    value(1; "In Progress") { Caption = 'In Progress'; }
    value(2; Completed) { Caption = 'Completed'; }
    value(3; Overdue) { Caption = 'Overdue'; }
}

// Update table field
field(44; Status; Enum "Milestone Status")
{
    Caption = 'Status';
}
```

#### Migration Consideration

Field type change from Option to Enum is **transparent** - no data migration needed if enum values match option ordinals exactly.

**However**, must ensure:
1. Enum value order matches Option member order exactly
2. Enum value captions match Option captions
3. All code referencing the Option is updated to use Enum syntax

#### Automation Potential

This task is **highly automatable**:
1. Script to find all Option fields (Grep/Glob)
2. Script to generate Enum files from Option definitions
3. Script to update field definitions
4. Manual verification and testing

A coding agent could handle 80% of this work with human review.

#### Risk Mitigation

**Test strategy**:
1. Convert 2-3 low-risk Options as pilot
2. Verify compilation and functionality
3. Roll out to remaining Options in batches

**Rollback plan**:
- Git branch for all changes
- Can revert field type changes if issues found
- Enums can remain unused if rollback needed

#### Files Affected (Sample)

**High Priority** (cross-module impact):
- Route Difficulty (Item 10b-010 - do first)
- Fighting Style, Cultural Tradition (shared across Fighter modules)
- Climate Zone (used in multiple modules)

**Medium Priority**:
- Milestone Status, Task Approval Status
- Skill Level, Patron Classification
- Protocol Type, Rule Type, Risk Level

**Low Priority**:
- Zone Type, Shipping Priority
- Bracket Format
- Single-use Options in UI pages

#### Recommendation
**Implement in phases**:
1. **Immediate**: High-priority cross-module Options (like Route Difficulty)
2. **Sprint 2**: Medium-priority business logic Options (20 fields)
3. **Sprint 3**: Low-priority UI-only Options (remaining 20 fields)

Can be partially automated with review tool scanning and code generation.

**Estimated Effort**: 20-30 hours total (3-4 hours per sprint over 3 sprints)

---

### Item 10b-012: Text Fields to Enums (Injury Type, Body Region, etc.)
**Status**: Text Field Antipattern - Should Be Enums
**Priority**: MEDIUM
**Effort**: 8-12 hours
**Risk**: MEDIUM (type changes, need validation)

#### Current State
- **Files Affected**: Multiple tables across Fighter Progression Analytics

**Specific Text Fields That Should Be Enums**:

From HealthInjury module:
- `Injury Type` - InjuryRecord.Table.al:34 (Text[100])
- `Body Region` - InjuryRecord.Table.al:39 (Text[100])

From CareerTransition module:
- `Role Type` - PlacementOpportunity.Table.al:28 (Text[50])
- `Target Role` - CareerTransitionPlan.Table.al:77 (Text[100])
- `Post-Career Status` - CareerTransitionPlan.Table.al:102 (Text[50])
- `Climate` - PlacementOpportunity.Table.al:53 (Text[50])

From SkillTranslation module:
- `Skill Category` - SkillAssessment.Table.al:34 (Text[50])
- `Cultural Tradition` - multiple tables (Text[100])
- `Cultural Style Classification` - (Text[100])
- `Arena Compatibility` - SkillTranslationRule.Table.al:38 (Text[20])

From FighterProfile module:
- `Fighting Style` - Resource.TableExt.al:50 (Text[100])

From Mentorship module:
- `Combat Style Focus` - (Text[100])
- `Specialization` - (Text[100])
- `Compensation Frequency` - (Text[20])

From PerformanceAnalytics module:
- `Technique Used` - (Text[100])
- `Peer Rank Tier` - (Text[50])

- **Review References**: Multiple review files (see Grep results lines 63-100)

#### Root Cause
Text fields used for what should be controlled vocabularies.

#### Impact
- **No validation** - Can enter any text, including typos
- **Inconsistent data** - "Broken Arm" vs "Arm Break" vs "Fracture - Arm"
- **Cannot query/report reliably** - Group by is meaningless
- **Cannot extend** - No way for PTEs to add values
- **Poor UX** - No dropdown, users must remember valid values

#### Proposed Approach

**Group 1: Medical Vocabulary** (HIGH Priority)
```al
enum 54XXX "Injury Type"
{
    Extensible = true;
    Caption = 'Injury Type';

    value(0; Fracture) { Caption = 'Fracture'; }
    value(1; Sprain) { Caption = 'Sprain'; }
    value(2; Strain) { Caption = 'Strain'; }
    value(3; Laceration) { Caption = 'Laceration'; }
    value(4; Contusion) { Caption = 'Contusion'; }
    value(5; Concussion) { Caption = 'Concussion'; }
    value(6; Dislocation) { Caption = 'Dislocation'; }
    value(7; Other) { Caption = 'Other'; }
}

enum 54XXX "Body Region"
{
    Extensible = true;
    Caption = 'Body Region';

    value(0; Head) { Caption = 'Head'; }
    value(1; Neck) { Caption = 'Neck'; }
    value(2; Torso) { Caption = 'Torso'; }
    value(3; "Left Arm") { Caption = 'Left Arm'; }
    value(4; "Right Arm") { Caption = 'Right Arm'; }
    value(5; "Left Leg") { Caption = 'Left Leg'; }
    value(6; "Right Leg") { Caption = 'Right Leg'; }
    value(7; Back) { Caption = 'Back'; }
}
```

**Group 2: Combat/Training Vocabulary** (MEDIUM Priority)
```al
enum 54XXX "Fighting Style"
{
    Extensible = true;
    Caption = 'Fighting Style';

    value(0; "Close Combat") { Caption = 'Close Combat'; }
    value(1; "Long Range") { Caption = 'Long Range'; }
    value(2; Grappling) { Caption = 'Grappling'; }
    value(3; "Mixed Techniques") { Caption = 'Mixed Techniques'; }
    value(4; Defensive) { Caption = 'Defensive'; }
    value(5; Aggressive) { Caption = 'Aggressive'; }
}

enum 54XXX "Skill Category"
{
    Extensible = true;
    Caption = 'Skill Category';

    value(0; Offensive) { Caption = 'Offensive'; }
    value(1; Defensive) { Caption = 'Defensive'; }
    value(2; Mobility) { Caption = 'Mobility'; }
    value(3; Tactical) { Caption = 'Tactical'; }
}
```

**Group 3: Career Vocabulary** (MEDIUM Priority)
```al
enum 54XXX "Post-Career Role"
{
    Extensible = true;
    Caption = 'Post-Career Role';

    value(0; Instructor) { Caption = 'Instructor'; }
    value(1; Coach) { Caption = 'Coach'; }
    value(2; Scout) { Caption = 'Scout'; }
    value(3; Commentator) { Caption = 'Commentator'; }
    value(4; Administrator) { Caption = 'Administrator'; }
    value(5; "Arena Manager") { Caption = 'Arena Manager'; }
}
```

#### Data Migration Challenge

**Problem**: Text fields contain freeform data that may not map cleanly to enum values.

**Migration Strategy**:
1. **Analyze existing data**: Query distinct values from each text field
2. **Map to enum**: Create mapping table for common values
3. **Handle unmapped**:
   - Option A: Map to "Other" enum value, keep text in Notes field
   - Option B: Allow custom values temporarily, gradually standardize
   - Option C: Pre-clean data before migration

**Example Migration**:
```al
procedure MigrateInjuryTypes()
var
    InjuryRecord: Record "Injury Record";
    InjuryTypeText: Text[100];
    InjuryTypeEnum: Enum "Injury Type";
begin
    // First, analyze what values exist
    InjuryRecord.SetFilter("Injury Type", '<>%1', '');
    if InjuryRecord.FindSet(true) then
        repeat
            InjuryTypeText := InjuryRecord."Injury Type";
            // Map text to enum
            case LowerCase(InjuryTypeText) of
                'fracture', 'broken bone', 'break':
                    InjuryTypeEnum := InjuryTypeEnum::Fracture;
                'sprain', 'twisted', 'twist':
                    InjuryTypeEnum := InjuryTypeEnum::Sprain;
                // ... more mappings
                else
                    InjuryTypeEnum := InjuryTypeEnum::Other;
            end;

            // Store mapped value
            // Note: Field type change means need creative migration approach
        until InjuryRecord.Next() = 0;
end;
```

#### Business Questions 💼

For **each text field**, need to answer:
1. **What are the valid values?** (Requires domain expertise - medical, combat, career)
2. **How many distinct values currently exist in data?**
3. **Can we standardize on finite list, or need "Other" option?**
4. **Should this be extensible?** (PTEs add custom injury types, fighting styles, etc.)

**Examples**:
- **Injury Type**: Medical domain - needs SME input. Are there standard ICD-10 codes to reference?
- **Fighting Style**: Combat domain - depends on game world lore
- **Cultural Tradition**: Fantasy domain - depends on world building
- **Compensation Frequency**: Simple - Monthly, Weekly, Per Session, Milestone-Based

#### Recommendation

**Phased approach by complexity**:

**Phase 1** (6 hours): Low-hanging fruit with obvious values
- Compensation Frequency (only a few values)
- Skill Category (already defined as Offensive/Defensive/Mobility/Tactical)
- Arena Compatibility (Strong/Moderate/Weak)

**Phase 2** (4 hours): Domain vocabulary (requires business input 💼)
- Injury Type and Body Region (medical vocabulary)
- Fighting Style and Combat Style (combat vocabulary)

**Phase 3** (2 hours): Shared cross-module enums
- Cultural Tradition (used in multiple modules - needs central enum)
- Climate (already exists as enum in Geographic module - reuse)

**Defer**: Text fields that truly are freeform (Technique Used, Notes, etc.)

**Estimated Effort**: 8-12 hours (assuming business stakeholders provide vocabulary lists)

---

## Category 3: Setup Table Design

### Item 10b-013: NimbusManufacturing Setup - Populate with Business Rules
**Status**: Setup Exists But Unused
**Priority**: MEDIUM
**Effort**: 4-6 hours
**Risk**: LOW (enhancements only)

#### Current State
- **Files Affected**:
  - `NimbusManufacturing/src/Setup/ManufacturingSetup.Table.al` (exists, has 6 fields)
  - `NimbusManufacturing/src/Production/ProductionOrderManager.Codeunit.al` (hardcodes priority 1-5)
  - `NimbusManufacturing/src/CustomOrder/CustomOrderProcessor.Codeunit.al` (hardcodes 30% deposit)
  - `NimbusManufacturing/src/Quality/QualityCheckpointEngine.Codeunit.al` (hardcodes thresholds)

- **Problem**:
  - **Setup table exists but is not used by any module**
  - Default Work Center field defined but never read
  - Default Quality Profile field defined but never read
  - Missing fields for hardcoded values found in other modules

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusManufacturing-Setup.md` lines 36-43, 114-125

#### Root Cause
Setup table was created as skeleton but integration with business logic was never completed.

#### Current Setup Fields (Unused)
```al
table "Manufacturing Setup"
{
    fields
    {
        field(10; "Production Order Nos."; Code[20]) // Number series - not integrated
        field(20; "Custom Order Nos."; Code[20])     // Number series - not integrated
        field(30; "Quality Test Nos."; Code[20])     // Number series - not integrated
        field(37; "Default Work Center"; Code[20])   // Never read by code
        field(43; "Default Quality Profile"; Code[20]) // Never read by code
        field(61; "Require Quality Approval"; Boolean) // Never checked by code
    }
}
```

#### Proposed Enhancement

**Add Missing Fields**:
```al
table "Manufacturing Setup"
{
    fields
    {
        // Existing fields (add TableRelations)
        field(37; "Default Work Center"; Code[20])
        {
            Caption = 'Default Work Center';
            TableRelation = "Work Center"."No.";  // Add validation
        }
        field(43; "Default Quality Profile"; Code[20])
        {
            Caption = 'Default Quality Profile';
            TableRelation = "Quality Checkpoint"."Code";  // Add validation
        }

        // NEW: Custom Order defaults (from CustomOrderProcessor)
        field(100; "Default Deposit %"; Decimal)
        {
            Caption = 'Default Deposit Percentage';
            InitValue = 30;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Default deposit percentage required for custom orders.';
        }
        field(110; "Min Custom Order Amount"; Decimal)
        {
            Caption = 'Minimum Custom Order Amount';
            InitValue = 1000;
            MinValue = 0;
        }

        // NEW: Production Order validation (from ProductionOrderManager)
        field(120; "Min Priority Rating"; Integer)
        {
            Caption = 'Minimum Priority Rating';
            InitValue = 1;
            MinValue = 1;
        }
        field(121; "Max Priority Rating"; Integer)
        {
            Caption = 'Maximum Priority Rating';
            InitValue = 5;
            MinValue = 1;
        }

        // NEW: Enchantment level validation
        field(130; "Min Enchantment Level"; Integer)
        {
            Caption = 'Minimum Enchantment Level';
            InitValue = 1;
            MinValue = 0;
        }
        field(131; "Max Enchantment Level"; Integer)
        {
            Caption = 'Maximum Enchantment Level';
            InitValue = 10;
            MinValue = 1;
        }

        // NEW: Quality thresholds (from QualityCheckpointEngine)
        field(140; "Quality Pass Threshold %"; Decimal)
        {
            Caption = 'Quality Pass Threshold %';
            InitValue = 85;
            MinValue = 0;
            MaxValue = 100;
        }
        field(141; "Critical Defect Threshold"; Integer)
        {
            Caption = 'Critical Defect Threshold';
            InitValue = 0;
            ToolTip = 'Maximum number of critical defects allowed before automatic failure.';
        }
    }
}
```

**Update Business Logic to Read Setup**:
```al
// In CustomOrderProcessor.Codeunit.al
local procedure CalculateDepositAmount(OrderAmount: Decimal): Decimal
var
    ManufacturingSetup: Record "Manufacturing Setup";
begin
    ManufacturingSetup.Get();
    exit(OrderAmount * ManufacturingSetup."Default Deposit %" / 100);
end;

// In ProductionOrderManager.Codeunit.al
local procedure ValidatePriority(Priority: Integer)
var
    ManufacturingSetup: Record "Manufacturing Setup";
begin
    ManufacturingSetup.Get();
    if (Priority < ManufacturingSetup."Min Priority Rating") or
       (Priority > ManufacturingSetup."Max Priority Rating") then
        Error('Priority must be between %1 and %2',
              ManufacturingSetup."Min Priority Rating",
              ManufacturingSetup."Max Priority Rating");
end;

// In QualityCheckpointEngine.Codeunit.al
local procedure CheckQualityThresholds(QualityScore: Decimal; CriticalDefects: Integer): Boolean
var
    ManufacturingSetup: Record "Manufacturing Setup";
begin
    ManufacturingSetup.Get();
    if CriticalDefects > ManufacturingSetup."Critical Defect Threshold" then
        exit(false);
    if QualityScore < ManufacturingSetup."Quality Pass Threshold %" then
        exit(false);
    exit(true);
end;
```

**Update Setup Page**:
Add groups for new fields:
```al
page "Manufacturing Setup"
{
    layout
    {
        area(Content)
        {
            group(General)
            {
                // Existing number series fields
            }
            group(Defaults)
            {
                // Existing default work center, quality profile
            }
            group("Custom Orders")
            {
                Caption = 'Custom Order Defaults';
                field("Default Deposit %"; Rec."Default Deposit %") { }
                field("Min Custom Order Amount"; Rec."Min Custom Order Amount") { }
            }
            group("Production Orders")
            {
                Caption = 'Production Order Validation';
                field("Min Priority Rating"; Rec."Min Priority Rating") { }
                field("Max Priority Rating"; Rec."Max Priority Rating") { }
            }
            group(Quality)
            {
                Caption = 'Quality Control';
                field("Quality Pass Threshold %"; Rec."Quality Pass Threshold %") { }
                field("Critical Defect Threshold"; Rec."Critical Defect Threshold") { }
            }
            group(Enchantment)
            {
                Caption = 'Enchantment Levels';
                field("Min Enchantment Level"; Rec."Min Enchantment Level") { }
                field("Max Enchantment Level"; Rec."Max Enchantment Level") { }
            }
        }
    }
}
```

#### Files to Modify
- `ManufacturingSetup.Table.al` - Add 10 new fields, add TableRelations to existing
- `ManufacturingSetup.Page.al` - Add UI groups for new fields
- `CustomOrderProcessor.Codeunit.al` - Replace hardcoded 30% with setup read
- `ProductionOrderManager.Codeunit.al` - Replace hardcoded 1-5 range with setup
- `QualityCheckpointEngine.Codeunit.al` - Read thresholds from setup

#### Recommendation
**Implement** - This completes the partial setup table and makes Manufacturing module configurable. Low risk (backward compatible - existing code works with InitValues).

**Estimated Effort**: 4-6 hours

---

### Item 10b-014: Exhibition Setup - Add Tier Thresholds
**Status**: Incomplete Setup - Missing Critical Fields
**Priority**: HIGH
**Effort**: Included in Item 10b-009
**Risk**: MEDIUM (affects CRM logic)

#### Current State
See **Item 10b-009: Patron Classification Tier Thresholds**.

This item is redundant with 10b-009. If using Patron Classification lookup table (10b-007 Option B), thresholds go there. If using setup table (10b-009 Option A), they go in Exhibition Setup.

**Recommendation**: Defer until 10b-007 and 10b-009 decisions made.

---

## Category 4: Architectural Conflicts

### Item 10b-015: Dual Difficulty Systems (NimbusSupply vs BranMysticalRoutePlanning) 🔗
**Status**: Architectural Conflict
**Priority**: CRITICAL
**Effort**: Same as Item 10b-010
**Risk**: HIGH

This item is the same as **Item 10b-010: Route Difficulty Standardization**.

See Item 10b-010 for full analysis and recommendations.

---

### Item 10b-016: Relationship Tier vs Patron Classification Mismatch 💼
**Status**: Conflicting Business Concepts
**Priority**: MEDIUM
**Effort**: 2-3 hours (after 10b-007 resolved)
**Risk**: LOW (clarification, not code change)

#### Current State
- **Files Affected**:
  - `NimbusExhibition/src/CRM/Contact.TableExt.al` - Has TWO classification fields:
    - Field "Relationship Tier" (Option: Bronze, Silver, Gold, Platinum)
    - Field "Patron Classification" (Text: General, Contributing, Supporting, Major)
  - `NimbusExhibition/src/CRM/CRMManager.Codeunit.al`:
    - `CalculateRelationshipTier()` returns Text: 'Standard', 'Silver', 'Gold', 'Platinum'
    - `UpdatePatronClassification()` uses Text: 'Major Patron', 'Supporting Patron', etc.

- **Problem**: **Are these the same concept or different?**
  - Tier calculation logic uses: Standard/Silver/Gold/Platinum
  - Tier field (Option) uses: Bronze/Silver/Gold/Platinum
  - Patron classification logic uses: General/Contributing/Supporting/Major

  **Mismatch**:
  - 'Standard' tier (from calculation) doesn't match 'Bronze' (from Option field)
  - Patron Classification seems to parallel tier but with different names

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusExhibition-CRM.md` line 37

#### Root Cause
Unclear business requirements - are these two different concepts or redundant?

#### Business Questions 💼

**Critical Decision Required**:

**Option A: They're the same concept - CONSOLIDATE**
- Patron Classification = Relationship Tier (just different names)
- Remove one, keep the other
- Map tier calculation to single enum

**Option B: They're different concepts - CLARIFY**
- Relationship Tier = Calculated from behavior (events attended, donations made)
- Patron Classification = Manually assigned/self-selected membership level
- Keep both but document relationship
- Example: Someone might be "Gold Tier" by behavior but classified as "Supporting Patron" by membership purchase

**Option C: Hybrid - Tier drives Classification**
- Relationship Tier is primary (calculated)
- Patron Classification is derived (auto-updated from tier)
- Classification adds additional metadata (benefits, perks, etc.)

#### Proposed Solution (Assuming Option A)

**Consolidate to single Relationship Tier enum**:
```al
enum 82002 "Relationship Tier"
{
    Extensible = true;
    Caption = 'Relationship Tier';

    value(0; Bronze)
    {
        Caption = 'Bronze';
        // Was "Standard" or "General Patron"
    }
    value(1; Silver)
    {
        Caption = 'Silver';
        // Was "Contributing Patron"
    }
    value(2; Gold)
    {
        Caption = 'Gold';
        // Was "Supporting Patron"
    }
    value(3; Platinum)
    {
        Caption = 'Platinum';
        // Was "Major Patron"
    }
}
```

**Update CalculateRelationshipTier**:
```al
procedure CalculateRelationshipTier(ContactNo: Code[20]): Enum "Relationship Tier"
var
    EventCount: Integer;
    TotalDonations: Decimal;
begin
    EventCount := GetContactEventCount(ContactNo);
    TotalDonations := GetTotalDonations(ContactNo);

    if (EventCount >= 10) and (TotalDonations >= 10000) then
        exit("Relationship Tier"::Platinum);
    if (EventCount >= 5) and (TotalDonations >= 5000) then
        exit("Relationship Tier"::Gold);
    if (EventCount >= 3) and (TotalDonations >= 1000) then
        exit("Relationship Tier"::Silver);
    exit("Relationship Tier"::Bronze);
end;
```

**Remove Patron Classification field**:
```al
// In Contact.TableExt.al
// DELETE this field:
// field(82001; "Patron Classification"; Text[50]) { }

// Keep only:
field(82000; "Relationship Tier"; Enum "Relationship Tier") { }
```

#### Files to Modify
- `Contact.TableExt.al` - Remove redundant field (or clarify usage)
- `CRMManager.Codeunit.al` - Update tier calculation to return Enum
- `CRMManager.Codeunit.al` - Remove or update UpdatePatronClassification procedure
- `ExhibitionSetup.Table.al` - Update "Default Patron Classification" field

#### Recommendation
**Requires business decision** 💼 - Cannot proceed without stakeholder clarifying if these are same/different concepts.

**If same**: Consolidate (2 hours effort)
**If different**: Document relationship and update code to maintain both correctly (3 hours effort)

**Estimated Effort**: 2-3 hours (after business decision)

---

### Item 10b-017: Event Type vs Event Status Enum Inconsistency
**Status**: Minor Inconsistency
**Priority**: LOW
**Effort**: 1-2 hours
**Risk**: LOW

#### Current State
- **Files Affected**:
  - `NimbusExhibition/src/Event/EventHeader.Table.al`:
    - Field "Status" uses Enum "Event Status" ✓ Good
    - Field "Event Type" uses Option ✗ Inconsistent

- **Problem**:
  - EventStatus is proper Extensible Enum
  - Event Type is Option (cannot extend)
  - Architectural inconsistency within same module

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusExhibition-Event.md` line 163

#### Proposed Solution

Convert Event Type Option to Enum:
```al
enum 82005 "Event Type"
{
    Extensible = true;
    Caption = 'Event Type';

    value(0; Exhibition) { Caption = 'Exhibition'; }
    value(1; Performance) { Caption = 'Performance'; }
    value(2; Workshop) { Caption = 'Workshop'; }
    value(3; Lecture) { Caption = 'Lecture'; }
    value(4; "Conservation Event") { Caption = 'Conservation Event'; }
}
```

Update field:
```al
field(33; "Event Type"; Enum "Event Type")
{
    Caption = 'Event Type';
}
```

#### Recommendation
**Implement** as part of Item 10b-011 (systematic Option to Enum conversion). Low-hanging fruit, standard conversion.

**Estimated Effort**: 1-2 hours (included in 10b-011)

---

### Item 10b-018: Realm vs Country/Region Terminology Conflict 🔗
**Status**: Terminology Inconsistency
**Priority**: MEDIUM
**Effort**: 4-6 hours (documentation + code updates)
**Risk**: MEDIUM (cross-module consistency)

#### Current State
- **Files Affected**:
  - `NimbusCoreFoundation/src/Trade/TradeRestriction.Table.al` - Uses both terms
  - Multiple modules reference geographic areas inconsistently

- **Problem**: **Conflicting terminology for the same concept**:
  - Some code uses "Realm" (fantasy world concept)
  - Some code uses "Country/Region" (BC standard table name)
  - Captions use both inconsistently
  - Comments/documentation use both

- **Examples**:
  - Field caption: "Restricted Realm" but TableRelation to "Country/Region"
  - Comment: "Check if item can be traded to this realm"
  - Field: "Country/Region Code"

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusCoreFoundation-Trade.md` line 43, 78

#### Root Cause
Extension built on standard BC table (Country/Region) but fantasy setting uses "Realm" terminology. Terminology not standardized across codebase.

#### Business Question 💼
**Which term should be canonical?**

**Option A: Use "Realm" throughout**
- Pro: Fits fantasy setting, more thematic
- Pro: Distinguishes from real-world countries
- Con: Conflicts with standard BC naming
- Con: More work to override standard captions

**Option B: Use "Country/Region" throughout**
- Pro: Consistent with BC platform
- Pro: Less overriding needed
- Con: Less thematic for fantasy world
- Con: May confuse in context of multi-planar setting

**Option C: Use both contextually**
- External-facing (captions, tooltips): "Realm"
- Internal (field names, code): "Country/Region"
- Pro: Best of both worlds
- Con: Inconsistency may cause confusion

#### Proposed Solution (Option C Recommended)

**Standardize on**:
- **Field names and code**: Use BC standard "Country/Region"
- **Captions and UI**: Use "Realm" for user-facing
- **Documentation**: Clarify that Realm = Country/Region in fantasy context

**Example**:
```al
field(10; "Country/Region Code"; Code[10])
{
    Caption = 'Realm Code';  // User sees "Realm"
    TableRelation = "Country/Region";
    ToolTip = 'Specifies the realm where this restriction applies.';
}
```

**Create glossary**:
```markdown
# Nubimancy Terminology Guide

## Geographic Terms
- **Realm**: Fantasy world equivalent of Country/Region. Used in UI/documentation.
- **Country/Region** (technical): BC table name, used in code and field names.
- **City**: Municipality within a realm.
- **Climate Zone**: Environmental classification (Temperate, Arid, Frozen, Aquatic, Volcanic).

## Usage Rules
1. Code/field names: Use "Country/Region" for consistency with BC platform
2. Captions/tooltips: Use "Realm" for thematic consistency
3. Comments: Prefer "Realm" unless referring to BC standard table
```

#### Files to Modify
- Review all uses of Country/Region terminology
- Update captions to "Realm" where user-facing
- Add ToolTips clarifying realm concept
- Create TERMINOLOGY.md document

#### Recommendation
**Option C** - Use both terms contextually. This respects BC standards while maintaining fantasy theme. Document the decision so future developers understand the pattern.

**Estimated Effort**: 4-6 hours (mostly documentation + caption updates)

---

## Category 5: Schema Refactoring

### Item 10b-019: Conservation Context as Structured Data
**Status**: Text Field Should Be Table
**Priority**: LOW
**Effort**: 6-8 hours
**Risk**: MEDIUM (new table, affects projects)

#### Current State
- **Files Affected**:
  - `NimbusExhibition/src/Project/Job.TableExt.al`
  - Field 82011 "Conservation Context" - Text[100]

- **Problem**:
  - Conservation Context is freetext
  - Cannot filter or report by context type
  - No validation
  - No structure (requirements, restrictions, species involved, etc.)

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusExhibition-Project.md` lines 28-32

#### Current Usage
Conservation projects might involve:
- Species protection (which species?)
- Habitat restoration (which habitat type?)
- Breeding programs (which species pair?)
- Medical care (which health condition?)
- Public education (which topic?)

Currently all stored as freetext like: "Habitat restoration for Arctic Gryphons in Frozen Wastes climate"

#### Proposed Solutions

**Option A: Create Conservation Context Table**
```al
table 82033 "Conservation Context"
{
    Caption = 'Conservation Context';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20]) { Caption = 'Code'; NotBlank = true; }
        field(2; "Description"; Text[100]) { Caption = 'Description'; }
        field(10; "Context Type"; Enum "Conservation Type")
        {
            Caption = 'Context Type';
            // Species Protection, Habitat Restoration, Breeding, Medical, Education
        }
        field(20; "Primary Species Code"; Code[20])
        {
            Caption = 'Primary Species Code';
            TableRelation = "Species Profile"."Species Code";  // If exists
        }
        field(30; "Climate Zone"; Code[20])
        {
            Caption = 'Climate Zone';
            TableRelation = "Climate Zone";
        }
        field(40; "Conservation Requirements"; Text[250])
        {
            Caption = 'Special Requirements';
        }
        field(50; "Regulatory Restrictions"; Text[250])
        {
            Caption = 'Regulatory Restrictions';
        }
    }

    keys
    {
        key(PK; "Code") { Clustered = true; }
        key(ByType; "Context Type", "Climate Zone") { }
    }
}
```

Then update Job extension:
```al
field(82011; "Conservation Context Code"; Code[20])
{
    Caption = 'Conservation Context';
    TableRelation = "Conservation Context";
}
```

**Pros**:
- Structured data enables reporting
- Can query "all projects for species X"
- Can track conservation requirements
- Foundation for conservation compliance features

**Cons**:
- Significant effort (table + pages + logic)
- May be over-engineering if projects are rare
- Requires Species/Habitat master data

---

**Option B: Keep Text Field, Add Helper Table**
Keep freetext field for flexibility, but add optional reference to Context table for common contexts.

```al
field(82011; "Conservation Context"; Text[100]) { }
field(82012; "Conservation Context Code"; Code[20])
{
    TableRelation = "Conservation Context";
    trigger OnValidate()
    begin
        if "Conservation Context Code" <> '' then begin
            ConservationContext.Get("Conservation Context Code");
            "Conservation Context" := ConservationContext.Description;
        end;
    end;
}
```

**Pros**:
- Flexibility (can use freetext or structured)
- Backward compatible
- Less effort

**Cons**:
- Dual approach may cause confusion
- Still have unstructured data

---

**Option C: Keep Text Field**
Conservation context is too variable to structure, keep as notes field.

**Pros**:
- No effort
- Maximum flexibility

**Cons**:
- Cannot query or report
- No validation

---

#### Business Question 💼
**How standardized are conservation contexts?**
- If there are 10-20 common contexts → Option A (structured)
- If every project is unique → Option C (freetext)
- If mix of both → Option B (hybrid)

#### Recommendation
**Requires business input** 💼. If conservation is core business, **Option A**. If conservation projects are rare/varied, **Option C**.

**Estimated Effort**: 6-8 hours (Option A)

---

### Item 10b-020: Task Dependency Validation and Circular Reference Check
**Status**: Missing Validation Logic
**Priority**: MEDIUM
**Effort**: 4-5 hours
**Risk**: LOW (enhancement to existing field)

#### Current State
- **Files Affected**:
  - `NimbusExhibition/src/Project/JobTask.TableExt.al`
  - Field 82011 "Dependency Task No." - Code[20] with no TableRelation

- **Problem**:
  - **No validation** - Can reference non-existent task
  - **No job boundary check** - Can reference task from different job
  - **No circular dependency detection** - Task A depends on B, B depends on A
  - **No completion checking** - Can set dependency but no logic prevents starting task before dependency complete

- **Review Reference**: `.docs/Reviewing/ByModule/NimbusExhibition-Project.md` lines 56-59

#### Proposed Solution

**Add TableRelation with filter**:
```al
field(82011; "Dependency Task No."; Code[20])
{
    Caption = 'Dependency Task No.';
    TableRelation = "Job Task"."Job Task No." where("Job No." = field("Job No."));

    trigger OnValidate()
    var
        DependencyTask: Record "Job Task";
    begin
        if "Dependency Task No." = '' then
            exit;

        // Validate dependency exists
        if not DependencyTask.Get("Job No.", "Dependency Task No.") then
            Error('Dependency task %1 does not exist for job %2', "Dependency Task No.", "Job No.");

        // Check for self-reference
        if "Dependency Task No." = "Job Task No." then
            Error('A task cannot depend on itself');

        // Check for circular dependency
        if CheckCircularDependency("Job No.", "Job Task No.", "Dependency Task No.") then
            Error('Circular dependency detected. Task %1 already depends on %2', "Dependency Task No.", "Job Task No.");
    end;
}

local procedure CheckCircularDependency(JobNo: Code[20]; SourceTask: Code[20]; TargetTask: Code[20]): Boolean
var
    JobTask: Record "Job Task";
begin
    // Recursive check: Does TargetTask eventually depend on SourceTask?
    if not JobTask.Get(JobNo, TargetTask) then
        exit(false);

    if JobTask."Dependency Task No." = '' then
        exit(false);

    if JobTask."Dependency Task No." = SourceTask then
        exit(true);  // Circular dependency found

    // Recursively check next level
    exit(CheckCircularDependency(JobNo, SourceTask, JobTask."Dependency Task No."));
end;
```

**Add dependency completion check**:
```al
// In ProjectManagement.Codeunit.al or Job Task trigger
trigger OnBeforeModifyStatus()
var
    DependencyTask: Record "Job Task";
begin
    // If starting this task, check dependency is complete
    if (Status = Status::"In Progress") and ("Dependency Task No." <> '') then begin
        if DependencyTask.Get("Job No.", "Dependency Task No.") then
            if DependencyTask.Status <> DependencyTask.Status::Completed then
                Error('Cannot start task %1. Dependency task %2 is not yet complete',
                      "Job Task No.", "Dependency Task No.");
    end;
end;
```

#### Enhancement: Multi-Level Dependencies

Current design only supports single dependency. Could enhance to support multiple:
- Task 5 depends on Task 2 AND Task 3 AND Task 4

Requires junction table:
```al
table 82034 "Job Task Dependency"
{
    fields
    {
        field(1; "Job No."; Code[20]) { }
        field(2; "Job Task No."; Code[20]) { }
        field(3; "Depends On Task No."; Code[20]) { }
        field(10; "Dependency Type"; Enum "Dependency Type")
        {
            // Finish-to-Start, Start-to-Start, Finish-to-Finish, Start-to-Finish
        }
    }

    keys
    {
        key(PK; "Job No.", "Job Task No.", "Depends On Task No.") { }
    }
}
```

#### Recommendation
**Implement validation logic** (4-5 hours). Defer multi-level dependencies unless business requires (adds 4-6 hours).

**Estimated Effort**: 4-5 hours (validation) or 8-10 hours (with multi-level support)

---

## Cross-Reference Matrix

Items with dependencies on other items:

| Item | Blocks | Blocked By | Cross-Module |
|------|--------|------------|--------------|
| 10b-001 | - | - | - |
| 10b-002 | - | - | - |
| 10b-003 | Phase 10a Broadcasting | - | RiniMultiRealmSportsBroadcasting |
| 10b-004 | - | - | RiniMultiRealmSportsBroadcasting |
| 10b-005 | - | - | - |
| 10b-006 | - | - | - |
| 10b-007 | 10b-009, 10b-016 | - | - |
| 10b-008 | - | - | - |
| 10b-009 | - | 10b-007 | - |
| 10b-010 | All route modules | - | NimbusSupply, BranMysticalRoutePlanning, RiniFighterProgressionAnalytics, DelyraPortalShopManagement |
| 10b-011 | - | - | All modules |
| 10b-012 | - | - | RiniFighterProgressionAnalytics |
| 10b-013 | - | - | - |
| 10b-014 | - | 10b-007, 10b-009 | - |
| 10b-015 | Same as 10b-010 | - | - |
| 10b-016 | - | 10b-007 | - |
| 10b-017 | - | - | - |
| 10b-018 | - | - | All modules using Country/Region |
| 10b-019 | - | - | - |
| 10b-020 | - | - | - |

---

## Implementation Roadmap

### Phase 10b-Alpha: Critical Blockers (Immediate) - 20 hours

**Goal**: Fix critical architectural issues blocking production readiness

1. **10b-003: Broadcasting Setup Table** (6 hours) 🔒
   - Creates configuration for 9 magic numbers
   - Unblocks Broadcasting module

2. **10b-010: Route Difficulty Standardization** (8 hours) 🔒🔗
   - Resolves dual difficulty system conflict
   - Enables cross-module route integration
   - **HIGH RISK** - Breaking change, coordinate across 4 modules

3. **10b-001: Guild Member Certification Junction** (5 hours) 🔒
   - Fixes critical business logic bug
   - Enables Guild module functionality

4. **10b-008: Communication Protocol Pages** (2 hours)
   - Quick win, enables Protocol management
   - Low risk, high usability value

---

### Phase 10b-Beta: High-Value Decisions (Week 2) - 18 hours

**Goal**: Complete high-priority data model improvements

5. **10b-007: Patron Classification** (6-8 hours) 💼
   - **Requires business decision**: Enum vs Table
   - Resolves Item 10b-009 and 10b-016
   - Enables patron tier configuration

6. **10b-013: Manufacturing Setup Population** (6 hours)
   - Makes existing setup table actually useful
   - Replaces 5+ hardcoded values
   - Low risk enhancement

7. **10b-011: Option to Enum Conversion - HIGH Priority** (6 hours)
   - Phase 1: Route Difficulty (already done in 10b-010)
   - Phase 1b: Fighting Style, Cultural Tradition, Skill Level
   - 10-12 high-priority Option fields
   - Can be parallelized

---

### Phase 10b-Gamma: Medium Priority (Week 3) - 16 hours

**Goal**: Complete systematic refactoring and cleanup

8. **10b-012: Text to Enum Conversion - Phase 1** (6 hours) 💼
   - **Requires business input** on valid values
   - Low-hanging fruit: Compensation Frequency, Skill Category, Arena Compatibility
   - Data migration for existing records

9. **10b-011: Option to Enum Conversion - MEDIUM Priority** (6 hours)
   - Phase 2: Milestone Status, Approval Status, Event Type
   - 15-20 medium-priority Option fields

10. **10b-004: Event Broadcast Recipient Junction** (4 hours)
    - Replace comma-separated text field
    - Enables queryable broadcast distribution
    - Includes data migration

---

### Phase 10b-Delta: Enhancements (Week 4) - 14 hours

**Goal**: Polish and optional improvements

11. **10b-002: Task Template Table** (6-8 hours) 💼
    - **Requires business decision**: Implement or remove?
    - If implement: Full template system
    - If remove: Delete field (30 min)

12. **10b-020: Task Dependency Validation** (5 hours)
    - Add circular dependency detection
    - Add completion checking
    - Enhancement to existing field

13. **10b-017: Event Type to Enum** (1 hour)
    - Quick consistency fix
    - Part of broader enum conversion

14. **10b-018: Realm vs Country/Region Terminology** (4 hours)
    - Documentation + caption standardization
    - Low risk, improves consistency

---

### Phase 10b-Epsilon: Defer or Optional (Backlog)

**Items deferred pending business decisions or lower priority**:

15. **10b-005: Clearance Arena Restriction Junction** (2-3 hours)
    - Low usage field
    - Include only if doing systematic junction table refactoring

16. **10b-006: Season Master Table** (4-5 hours)
    - Only if season management becomes important
    - Currently just grouping labels

17. **10b-012: Text to Enum Conversion - Phase 2** (4-6 hours)
    - Complex domain vocabularies (Injury Type, Body Region)
    - Requires medical/combat domain expertise
    - Defer until vocabularies defined

18. **10b-019: Conservation Context Table** (6-8 hours) 💼
    - Only if conservation is core business
    - Requires understanding of conservation project patterns

---

## Decision Log Template

For each item requiring business decision (marked 💼), use this template:

```markdown
### Decision: [Item Number] - [Item Name]

**Date**: YYYY-MM-DD
**Participants**: [Names/Roles]

#### Question
[The specific question requiring decision]

#### Options Evaluated
1. **Option A**: [Description]
   - Pros: [List]
   - Cons: [List]
   - Effort: X hours

2. **Option B**: [Description]
   - Pros: [List]
   - Cons: [List]
   - Effort: Y hours

#### Decision
[Selected option and rationale]

#### Action Items
- [ ] Task 1 - [Owner]
- [ ] Task 2 - [Owner]

#### Impact Assessment
- Files affected: [List]
- Modules affected: [List]
- Breaking changes: Yes/No
- Data migration required: Yes/No
```

---

## Appendix A: Phase 10a Completed Items (For Context)

Phase 10a (Mechanical Improvements) completed **142 items** including:

- **76 SetLoadFields**: Automated performance optimization
- **10 SetLoadFields Reviewed**: Complex queries requiring manual review
- **Data Classification**: Systematic application to fields (separate effort)
- **Permission Sets**: Created skeletal permission sets (20 files)
- **Error Pattern**: Converted Error() to ErrorInfo pattern (automated)
- **Tooltip Cleanup**: Removed redundant tooltips (automated)

**Phase 10a Status**: ✓ Complete - All mechanical improvements applied

**Phase 10b Focus**: Items that require **human architectural judgment** and **business logic understanding** that couldn't be automated.

---

## Appendix B: Item Complexity Matrix

| Item | Technical Complexity | Business Complexity | Breaking Change | Estimated Hours |
|------|---------------------|--------------------|-----------------|--------------------|
| 10b-001 | Medium | Low | No | 4-6 |
| 10b-002 | Medium | High | Maybe | 6-8 (or 0.5 if remove) |
| 10b-003 | Low | Medium | No | 4-6 |
| 10b-004 | Low | Low | Yes | 3-4 |
| 10b-005 | Low | Low | No | 2-3 |
| 10b-006 | Low | Medium | No | 4-5 |
| 10b-007 | Medium | High | Yes | 3-4 (Enum) or 6-8 (Table) |
| 10b-008 | Low | Low | No | 2-3 |
| 10b-009 | Low | Medium | No | Included in 10b-007 |
| 10b-010 | High | Medium | Yes | 6-8 |
| 10b-011 | Medium | Low | Yes | 20-30 (phased) |
| 10b-012 | Medium | High | Yes | 8-12 |
| 10b-013 | Low | Medium | No | 4-6 |
| 10b-014 | N/A | N/A | N/A | See 10b-007, 10b-009 |
| 10b-015 | N/A | N/A | N/A | Same as 10b-010 |
| 10b-016 | Low | High | No | 2-3 |
| 10b-017 | Low | Low | Yes | 1-2 |
| 10b-018 | Low | Low | No | 4-6 |
| 10b-019 | Medium | High | No | 6-8 |
| 10b-020 | Medium | Low | No | 4-5 |

**Total Estimated Effort**: 40-60 hours (excluding duplicates 10b-014, 10b-015)

---

## Appendix C: Business Stakeholder Input Required 💼

The following items **cannot proceed** without business decisions:

### Critical Decisions (Block Progress)
1. **10b-007**: Patron Classification - Enum or Table? What are the tiers?
2. **10b-010**: Route Difficulty - 4-level or 5-level system? What do levels mean?
3. **10b-012**: Injury Types, Body Regions - What are valid values? Use medical standards?

### Medium Decisions (Affect Scope)
4. **10b-002**: Task Templates - Implement feature or remove field?
5. **10b-016**: Relationship Tier vs Patron Classification - Same or different concepts?
6. **10b-019**: Conservation Context - How structured should it be?

### Low Decisions (Clarification)
7. **10b-018**: Realm vs Country/Region - Which term is canonical?

**Recommendation**: Schedule **2-hour workshop** with business stakeholders to review Items 10b-007, 10b-010, 10b-012, 10b-002, 10b-016, and 10b-019. Get decisions documented in Decision Log. Then implementation can proceed efficiently.

---

## Summary

Phase 10b addresses **31 architectural decisions** across **5 categories**:

1. **Missing Tables** (8 items) - Create junction tables, templates, configuration
2. **Complex Enum Conversions** (12 items) - Replace Options/Text with Enums
3. **Setup Table Design** (4 items) - Populate setup tables with business rules
4. **Architectural Conflicts** (4 items) - Resolve duplicate systems
5. **Schema Refactoring** (3 items) - Multi-table changes

**Total Effort**: 40-60 hours over 4 weeks

**Critical Path**:
- Week 1: Items 10b-003, 10b-010, 10b-001, 10b-008 (Blockers)
- Week 2: Items 10b-007, 10b-013, 10b-011 Phase 1 (High Value)
- Week 3: Items 10b-012, 10b-011 Phase 2, 10b-004 (Systematic)
- Week 4: Items 10b-002, 10b-020, 10b-017, 10b-018 (Polish)

**Success Criteria**:
- All blocking architectural conflicts resolved
- Data model normalized (no comma-separated fields in critical tables)
- Enums used consistently (no Options for business logic)
- Setup tables populated and used by business logic
- Cross-module consistency (difficulty, terminology)

**Risk Mitigation**:
- 11 breaking changes require careful migration
- 7 items need business stakeholder decisions
- 4 items have cross-module dependencies requiring coordination

This inventory provides decision-ready analysis for each item. A thinking model can now review and provide specific architectural recommendations based on patterns, risks, and business context.

---

**End of Phase 10b Inventory**
**Next Step**: Business stakeholder review session + architectural recommendations from thinking model
