# Nubimancy Code Improvement Instructions for Autonomous Agents

## Overview

This document provides step-by-step instructions for agents improving the Nubimancy multi-hero ERP system based on architectural reviews. The project consists of 20 Business Central AL extensions with 701 files that have been reviewed, generating 108 detailed review reports with categorized findings.

**Project Structure:**
- **AppSource Extensions (4):** NimbusCoreFoundation, NimbusSupply, NimbusExhibition, NimbusManufacturing
- **Hero PTEs (16):** Bran (3), Rini (3), Weltina (3), Delyra (3), Thorin (3), + 1 special
- **Total Files Reviewed:** 701 AL files across 108 modules
- **Review Location:** `C:\Work\nubi-ado\private\NubimancyPencilSketch\.docs\Reviewing\`
- **Improvement Tracking:** `improvement-progress.json` in `.docs\Improving\` folder
- **Progress Script:** `Get-ImprovementProgress.ps1` in `.docs\Improving\` folder

## Core Improvement Workflow

Follow this workflow for each work session:

### Step 1: Identify Next Actionable Improvement

Run the progress tracking script to identify unblocked work:

```powershell
cd C:\Work\nubi-ado\private\NubimancyPencilSketch\.docs\Improving
.\Get-ImprovementProgress.ps1
```

The script outputs:
- **Overall Status:** Extension improvement completion percentages
- **Next Mechanical Fixes:** Automated improvements ready to apply
- **Pending Decisions:** Items requiring human judgment before proceeding
- **Strategic Groupings:** Related fixes that should be done together

**Selection Criteria:**
- Start with "Mechanical Fixes" (low-risk, high-value)
- Group related fixes (e.g., all SetLoadFields additions in one module)
- Prioritize CRITICAL and HIGH severity issues first
- Respect dependencies (some fixes enable others)

### Step 2: Read Review Documentation

Locate and read the review file for your selected module:

**Review Files Location:**
`C:\Work\nubi-ado\private\NubimancyPencilSketch\.docs\Reviewing\{ExtensionName}-{ModuleName}.md`

**Key Sections to Read:**
1. **Summary:** Overall issue counts and severity levels
2. **Findings by Category:** Specific issues with file:line references
3. **Notes:** Module-specific observations and critical issues

### Step 3: Classify Issues by Automation Potential

For each issue in the review, classify it:

#### ✅ Mechanical Fixes (Can Automate)
Issues that can be fixed automatically with high confidence:

**Performance:**
- Add `SetLoadFields()` before `.FindSet()`, `.Find()`, `.Get()` calls
- Add SIFT keys (`SumIndexFields`) for aggregation queries
- Cache repeated calculations in local variables

**Security (Basic):**
- Add `DataClassification = ToBeClassified` to fields (temporary measure)
- Mark test/temporary tables with `TableType = Temporary`

**Extensibility (Basic):**
- Add `Extensible = true` to enums
- Add `Label` keyword to user-facing strings

**Sustainability:**
- Remove redundant ToolTips that duplicate table-level definitions

#### ⚠️ Semi-Automated Fixes (Agent Proposes, Human Reviews)
Issues where agent can propose solutions but human should validate:

**Naming:**
- Remove spaces from object/field names (BREAKING: requires refactoring all references)
- Add NIM/PTE prefixes to extension fields
- Rename files to match standards (ObjectName.ObjectType.al)

**Error Handling:**
- Convert `Error('text')` to ErrorInfo pattern
- Add suggested actions to error messages

**Extensibility (Advanced):**
- Add integration events at key business logic points
- Create event publishers for extensibility

**UX:**
- Add `AboutTitle` and `AboutText` to pages
- Promote key fields and actions
- Add FactBoxes for related data

#### 🤔 Requires Human Decision (Cannot Automate)
Issues requiring business/architectural decisions:

**Data Model:**
- Convert Text fields to Enums (must design enum values)
- Create Setup tables (must design table structure)
- Add validation logic (must understand business rules)

**Business Logic:**
- Move magic numbers to Setup tables (requires Setup table design)
- Design threshold/configuration systems
- Implement missing business rules

**Security (Advanced):**
- Assign proper DataClassification levels (CustomerContent, EndUserIdentifiableInformation, etc.)
- Design permission set granularity and assignments
- Implement security filtering

**Extensibility (Design):**
- Design interface contracts
- Plan event publisher signatures
- Define extensibility points

### Step 4: Execute Mechanical Fixes

For mechanical fixes, follow this safe process:

1. **Read the source file(s)** to verify current state
2. **Apply the fix** using Edit tool with exact string matching
3. **Validate the change** by re-reading the modified lines
4. **Update progress tracking** to mark fix as completed

**Safety Rules:**
- ALWAYS read files before editing
- Use exact string matching (no regex substitutions)
- Test one fix at a time for first few files
- If unsure, mark as "requires review" and skip

### Step 5: Propose Semi-Automated Fixes

For semi-automated fixes:

1. **Analyze the issue** and understand impact
2. **Generate proposed solution** with specific code changes
3. **Document risks and dependencies**
4. **Present to human** with clear approval request
5. **Wait for explicit approval** before applying
6. **Apply approved changes** following mechanical fix process

### Step 6: Document Decision Items

For items requiring decisions:

1. **Extract the question** from the review finding
2. **Provide context** (current state, options, trade-offs)
3. **Suggest recommendation** based on best practices
4. **Log in improvement-progress.json** under pendingDecisions
5. **Do not attempt to implement** until decision is made

### Step 7: Update Progress Tracking

After completing any improvements:

```json
{
  "extensions": {
    "NimbusCoreFoundation": {
      "modules": {
        "Setup": {
          "status": "in-progress",
          "issueCount": 39,
          "fixedCount": 5,
          "mechanicalFixes": {
            "completed": ["Add SetLoadFields to GeneralSetup.Get()"],
            "pending": []
          },
          "pendingDecisions": [
            "Design Setup table structure for magic number migration"
          ],
          "lastUpdated": "2026-02-03"
        }
      }
    }
  }
}
```

## Improvement Categories Reference

### Category 1: Naming (HIGH Priority, BREAKING Changes)

**Common Issues:**
- Spaces in object/field names
- Missing NIM/PTE prefixes on extensions
- File naming doesn't match standards

**Fix Strategy:**
- Plan comprehensive refactoring session
- Fix all naming violations at once (avoid multiple breaking changes)
- Use AL Language extension's rename refactoring when possible
- Update all references (Grep for usage before renaming)

**Estimated Effort Per Module:** 2-8 hours depending on violation count

### Category 2: Security (CRITICAL Priority, Safe Changes)

**Common Issues:**
- Missing DataClassification properties
- No permission sets defined
- Missing security filtering

**Fix Strategy - Phase 1 (Mechanical):**
- Add `DataClassification = ToBeClassified` to all fields
- This unblocks certification but needs Phase 2

**Fix Strategy - Phase 2 (Decision Required):**
- Review each field and assign proper classification:
  - `CustomerContent` - Business data (orders, products, etc.)
  - `EndUserIdentifiableInformation` - User names, contact info
  - `AccountData` - Authentication data
  - `CompanyConfidential` - Sensitive business data
  - `ToBeClassified` - Temporary placeholder

**Fix Strategy - Phase 3 (Design Required):**
- Design permission set structure (one per role/feature)
- Assign object permissions
- Add security filtering to tables

**Estimated Effort:** Phase 1: 30 min/module, Phase 2: 2-4 hours/module, Phase 3: 4-8 hours/extension

### Category 3: Performance (HIGH Priority, Low Risk)

**Common Issues:**
- Missing SetLoadFields before queries
- No SIFT keys for aggregations
- Inefficient loops and repeated queries

**Fix Strategy (Mechanical):**
```al
// BEFORE
if MyRecord.Get(RecordId) then
    ProcessRecord(MyRecord);

// AFTER
MyRecord.SetLoadFields(FieldA, FieldB);  // Only load needed fields
if MyRecord.Get(RecordId) then
    ProcessRecord(MyRecord);
```

**Fix Strategy (Requires Analysis):**
- Analyze which fields are actually used in subsequent code
- Add those fields to SetLoadFields call
- Test to ensure no missing field access

**Estimated Effort:** 5-10 min per fix

### Category 4: Error Handling (MEDIUM Priority, Medium Risk)

**Common Issues:**
- Legacy `Error('message')` instead of ErrorInfo
- No suggested actions for errors
- Hard-coded error messages (no Labels)

**Fix Strategy:**
```al
// BEFORE
Error('City %1 not found', CityCode);

// AFTER
Error(CityNotFoundErr, CityCode);  // With Label defined as:
CityNotFoundErr: Label 'City %1 not found', Comment='%1 = City Code';
```

**Advanced Pattern:**
```al
// ErrorInfo with suggested action
local procedure ValidateCity(CityCode: Code[20])
var
    ErrorInfo: ErrorInfo;
begin
    if not City.Get(CityCode) then begin
        ErrorInfo.Title := CityNotFoundErr;
        ErrorInfo.Message := StrSubstNo(CityNotFoundDetailMsg, CityCode);
        ErrorInfo.AddAction('Open City List', Codeunit::"City Management", 'OpenCityList');
        Error(ErrorInfo);
    end;
end;
```

**Estimated Effort:** 10-15 min per conversion

### Category 5: Extensibility (HIGH Priority, Requires Design)

**Common Issues:**
- Missing integration events
- Non-extensible enums
- No Labels (prevents translation)

**Fix Strategy - Mechanical:**
```al
// Add Extensible to enums
enum 80001 "Climate Zone"  // BEFORE
{
    value(0; Temperate) { }
}

enum 80001 "Climate Zone"  // AFTER
{
    Extensible = true;
    value(0; Temperate) { }
}
```

**Fix Strategy - Requires Design:**
```al
// Add integration events at key business points
procedure ProcessOrder(OrderNo: Code[20])
begin
    OnBeforeProcessOrder(OrderNo);
    // ... business logic ...
    OnAfterProcessOrder(OrderNo);
end;

[IntegrationEvent(false, false)]
local procedure OnBeforeProcessOrder(OrderNo: Code[20])
begin
end;
```

**Estimated Effort:** Mechanical (enum): 2 min/fix, Design (events): 15-30 min per procedure

### Category 6: Data Model (MEDIUM Priority, Requires Design)

**Common Issues:**
- Text fields instead of Enums
- Magic numbers instead of Setup tables
- Missing validation logic

**Fix Strategy (Requires Decision):**
1. Identify all hardcoded values/options
2. Design enum or Setup table structure
3. Create new objects
4. Refactor code to use new objects
5. Migrate data if needed

**Estimated Effort:** 4-12 hours per conversion

### Category 7: UX (LOW Priority, Low Risk)

**Common Issues:**
- Missing AboutTitle/AboutText
- No promoted fields/actions
- Missing FactBoxes

**Fix Strategy:**
```al
page 80001 "City List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = City;
    AboutTitle = 'About Cities';  // ADD
    AboutText = 'Manage realm cities and their geographic data...';  // ADD

    layout { ... }
}
```

**Estimated Effort:** 10-15 min per page

### Category 8: Business Logic (MEDIUM Priority, Requires Analysis)

**Common Issues:**
- Magic numbers in calculations
- Hardcoded thresholds
- Business rules not in Setup

**Fix Strategy:**
1. Identify hardcoded values
2. Design Setup table (requires decision)
3. Create Setup table and page
4. Refactor code to read from Setup
5. Set default values

**Estimated Effort:** 6-12 hours per Setup table

### Category 9: Sustainability (LOW Priority, Low Risk)

**Common Issues:**
- Missing XML documentation comments
- Redundant ToolTips on page fields
- No code comments

**Fix Strategy (Mechanical - Remove Redundant ToolTips):**
```al
// BEFORE: Redundant ToolTip duplicates table definition
field("City Code"; Rec."City Code")
{
    ToolTip = 'Specifies the city code';  // REDUNDANT
}

// AFTER: Remove if table field already has ToolTip
field("City Code"; Rec."City Code")
{
    // ToolTip inherited from table
}
```

**Fix Strategy (Requires Thought - Add Documentation):**
```al
/// <summary>
/// Calculates the effective climate zone for a city based on realm and local overrides
/// </summary>
/// <param name="CityCode">The city to calculate climate for</param>
/// <returns>The calculated climate zone enum value</returns>
procedure GetEffectiveClimateZone(CityCode: Code[20]): Enum "Climate Zone"
```

**Estimated Effort:** Mechanical: 2 min/fix, Documentation: 5-10 min per procedure

## Strategic Improvement Approaches

### Approach A: Module-by-Module Deep Fix
Fix ALL issues in one module before moving to next:
- ✅ Complete closure on each module
- ✅ Easier to test thoroughly
- ❌ Slower to see project-wide progress
- ❌ May encounter blocking decisions

**Best For:** Small teams, thorough quality focus

### Approach B: Category Sweep Across All Modules
Fix one category (e.g., all Performance issues) across entire project:
- ✅ Consistent patterns learned once
- ✅ Can parallelize (different people, different categories)
- ❌ Modules remain partially improved for longer
- ❌ More context switching

**Best For:** Large teams, parallel work, learning phase

### Approach C: Priority-First Across Project
Fix all CRITICAL, then all HIGH, then MEDIUM issues across everything:
- ✅ Maximum risk reduction first
- ✅ Could ship with only CRITICAL/HIGH fixed
- ❌ Harder to track "done" state per module
- ❌ May leave modules in inconsistent states

**Best For:** Production readiness focus, risk mitigation

### Approach D: Mechanical-First, Then Decisions
Do all mechanical fixes first, batch all decision items for dedicated sessions:
- ✅ Fast progress on safe changes
- ✅ Efficient batching of decision-making
- ❌ Some fixes blocked until decisions made
- ❌ May need to revisit code multiple times

**Best For:** Agent-heavy workflows, decision batching

## Recommended Strategy for This Project

**Phase 1: Security Foundation (Week 1)**
- Add `DataClassification = ToBeClassified` to ALL fields (mechanical)
- Create skeleton permission sets for each extension
- Goal: Unblock AppSource certification path

**Phase 2: Performance Quick Wins (Week 2)**
- Add SetLoadFields to ALL queries (mechanical with analysis)
- Identify and add SIFT keys for aggregations
- Goal: Eliminate performance anti-patterns

**Phase 3: Error Handling Modernization (Week 2-3)**
- Convert all Error() to ErrorInfo with Labels
- Add suggested actions where appropriate
- Goal: Better user experience, translation-ready

**Phase 4: Decision Session - Data Model (Week 3)**
- Review all Text-to-Enum candidates
- Design all needed Setup table structures
- Approve magic number migration plans
- Goal: Complete architectural decisions

**Phase 5: Naming Refactoring (Week 4)**
- ONE BIG BREAKING CHANGE: Fix all naming violations
- Remove spaces, add prefixes, fix file names
- Goal: Standards compliance, single breaking change

**Phase 6: Extensibility & Events (Week 5)**
- Make all enums Extensible
- Add integration events to business logic
- Goal: Enable PTE development

**Phase 7: UX Polish (Week 6)**
- Add AboutTitle/AboutText to all pages
- Promote key fields and actions
- Add helpful FactBoxes
- Goal: Professional user experience

## Quality Validation

After each improvement session, validate:

1. **Compilation:** `alc /project:.`
2. **No Regressions:** Test affected functionality
3. **Progress Update:** Update improvement-progress.json
4. **Commit:** Git commit with clear message describing improvements

## Common Pitfalls to Avoid

1. **Don't mix mechanical and breaking changes** - Keep them separate
2. **Don't skip reading files before editing** - Always verify current state
3. **Don't assume field usage** - Analyze SetLoadFields additions carefully
4. **Don't batch unrelated fixes in one commit** - Keep commits focused
5. **Don't implement before decisions are made** - Log decision items and wait

## Tools and Helpers

**VS Code AL Language Extension:**
- Use "Rename Symbol" for safe refactoring
- Use "Find All References" before renaming
- Use AL Formatter for consistent style

**PowerShell Scripts:**
- `Get-ImprovementProgress.ps1` - Track progress
- `Find-MechanicalFixes.ps1` - Identify safe automation candidates

**Git Workflow:**
- Create feature branch per category or module
- Commit frequently with descriptive messages
- Tag releases after major improvement phases

---

*This document guides both human developers and autonomous agents through the systematic improvement of the Nubimancy codebase based on architectural review findings.*
