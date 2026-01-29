# Nubimancy Build Instructions for Autonomous Agents

## Overview

This document provides step-by-step instructions for agents building the Nubimancy multi-hero ERP system. The project consists of 19 Business Central AL extensions (4 AppSource + 15 PTEs) spanning object ranges 50,000-83,799, with 114 total implementation phases across all extensions.

**Project Structure:**
- **AppSource Extensions (4):** Nimbus Core Foundation, Nimbus Supply, Nimbus Exhibition, Nimbus Manufacturing
- **Hero PTEs (15):** Bran (5), Thorin (4), Rini (3), Delyra (2), Weltina (1)
- **Total Object Range:** 50,000-83,799 (33,800 objects)
- **Documentation Location:** `C:\Work\Nubimancy\NubimancyPencilSketch\.docs\`
- **Progress Tracking:** `build-progress.json` in `.docs` folder
- **Progress Script:** `Get-BuildProgress.ps1` in `.docs` folder

## Core Build Workflow

Follow this workflow for each work session:

### Step 1: Identify Next Actionable Task

Run the progress tracking script to identify unblocked work:

```powershell
cd C:\Work\Nubimancy\NubimancyPencilSketch\.docs
.\Get-BuildProgress.ps1
```

The script outputs:
- **Overall Status:** Extension completion percentages
- **Next Actionable Tasks:** Top 5 unblocked phases ready to start
- **Critical Path Analysis:** Phases blocking the most downstream work

**Selection Criteria:**
- Choose tasks from "Next Actionable Tasks" section (these are unblocked)
- Prioritize tasks in "Critical Path Analysis" if available (high-impact work)
- Always start with Nimbus Core Foundation Phase 1 if nothing is complete
- Respect dependency chains (never work on blocked tasks)

### Step 2: Read Task Documentation

Locate and read the specification file for your selected task:

**AppSource Extensions:**
- Nimbus Core Foundation: `appsource\NimbusCoreFoundation.md`
- Nimbus Supply: `appsource\NimbusSupply.md`
- Nimbus Exhibition: `appsource\NimbusExhibition.md`
- Nimbus Manufacturing: `appsource\NimbusManufacturing.md`

**Hero PTEs (organized by folder):**
- Bran: `bran\MysticalRoutePlanning.md`, `bran\ArcaneScrollProcessing.md`, `bran\CaravanFestivalCoordination.md`, `bran\EnchantmentRefreshServices.md`, `bran\PortalShopManagement.md`
- Thorin: `thorin\DwarvenAleQualityTracking.md`, `thorin\TavernNetworkRelationshipManagement.md`, `thorin\CommunityEventOrchestration.md`
- Rini: `rini\DimensionalTournamentBrackets.md`, `rini\FighterProgressionAnalytics.md`, `rini\MultiRealmSportsBroadcasting.md`
- Delyra: `delyra\MultiPlanarWorkCenters.md`, `delyra\EnchantmentRefreshServices.md` (shared with Bran)
- Weltina: `weltina\AdvancedCreatureCareProtocols.md`, `weltina\PatronAuctionManagement.md`, `weltina\MultiHabitatManagement.md`

**Key Sections to Read:**
1. **Features:** Understand what the extension does
2. **Objects:** Tables, enums, pages, codeunits to create
3. **Implementation Sequence:** Find the phase you're working on
4. **Quality Checklist:** Validation criteria (use this in Step 5)
5. **Test Scenarios:** Expected behavior for validation
6. **Integration Dependency Visualization:** Understand cross-extension dependencies

### Step 3: Clarify Ambiguities (If Needed)

If the specification is unclear or you need additional context:

**Option A: Check Nubimancy Knowledge Repository**
- If you know the location of the Nubimancy knowledge repository, read relevant documentation directly
- Look for architectural decisions, integration patterns, or design rationale
- Common topics: climate hierarchy, guild system design, lunar cycle calculations, multi-hero UI patterns

**Option B: Pause for Human Clarification**
- Use AskUserQuestion tool to clarify requirements
- Be specific about what's ambiguous (e.g., "Should RouteHeader store distance in km or miles?")
- Reference the specification section that needs clarification

**Do NOT proceed with implementation if:**
- Object ranges are unclear or conflicting
- Table relationships are ambiguous
- Integration points with other extensions are not well-defined
- Business logic calculations lack sufficient detail

### Step 4: Implement the Phase

Create AL code files following Business Central best practices:

**File Organization:**
```
NubimancyPencilSketch\
├── src\
│   ├── Tables\
│   │   ├── Table<ObjectID>.<TableName>.al
│   │   └── TableExt<ObjectID>.<TableName>.al
│   ├── Pages\
│   │   ├── Page<ObjectID>.<PageName>.al
│   │   └── PageExt<ObjectID>.<PageName>.al
│   ├── Codeunits\
│   │   └── Codeunit<ObjectID>.<CodeunitName>.al
│   └── Enums\
│       └── Enum<ObjectID>.<EnumName>.al
```

**Naming Conventions:**
- Use PascalCase for all identifiers
- No abbreviations (write "Customer" not "Cust")
- Object names should be descriptive (e.g., "CityMasterData" not "City1")
- Field names follow BC conventions (e.g., "City Code" not "CityCode" or "city_code")

**Key Implementation Guidelines:**
1. **Respect Object Ranges:** Each extension has a specific range (see spec "Object Range" section)
2. **Use BC Native Tables:** Extend existing BC tables where possible (don't recreate Customer, Item, Location)
3. **Table Relations:** Define all foreign key relationships with `TableRelation` property
4. **Validation Logic:** Implement in table `OnValidate` triggers, not page controls
5. **ApplicationArea:** Set correctly per hero (e.g., 'Nubimancy-Core', 'Nubimancy-Logistics', 'Nubimancy-Distribution')
6. **DataClassification:** Use `CustomerContent` for business data
7. **Enums Before Tables:** Always create enum definitions before tables that reference them
8. **Error Messages:** Clear and actionable (use `FieldCaption()` in error messages)

**Security Guidelines:**
- Never hard-code credentials or API keys
- Use setup tables for configuration values
- No SQL injection vulnerabilities (use parameterized queries)
- Validate all user input in table OnValidate triggers

**Integration Points:**
- When extending BC native tables (e.g., Location BC 14), use `tableextension` syntax
- When calling other Nubimancy extensions, verify dependency is in "Depends On" section
- Climate hierarchy: Always inherit Realm → City → Location with optional overrides
- City Code linking: PostCode → City Code → City master table

### Step 5: Validate Using Quality Checklist

Each specification file has a "Quality Checklist" section. Verify your implementation against ALL criteria:

**Data Model Quality:**
- Object ranges correct
- Table relations defined
- Field naming conventions followed
- Enum values clearly named

**Business Logic Quality:**
- Calculations documented with examples
- Error handling implemented
- No magic numbers (use named constants)
- Climate/lunar cycle/trade compliance logic follows Core Foundation patterns

**Integration Quality:**
- Uses Core Foundation tables correctly (City, Guild, Cultural Rules)
- Extends BC native tables (not custom duplicates)
- Cross-extension dependencies verified

**UI Quality:**
- ApplicationArea set correctly
- Profile configurations for hero roles
- FastTabs organized by function
- List pages have filters and sorting

**Code Quality:**
- Comments explain WHY, not WHAT
- Complex calculations documented
- Consistent error handling patterns
- No hard-coded values

**Testing Readiness:**
- Read "Test Scenarios" section
- Verify your implementation handles each scenario correctly
- Check edge cases (e.g., empty climate override, missing City Code)

### Step 6: Update build-progress.json

After completing and validating a phase, update the progress tracker:

**Location:** `C:\Work\Nubimancy\NubimancyPencilSketch\.docs\build-progress.json`

**Update Process:**
1. Read the current JSON file
2. Locate the extension and phase you completed
3. Update the phase `status` field:
   - `"not-started"` → `"completed"`
   - Or if partially done: `"not-started"` → `"in-progress"`
4. Update the extension-level `status` if all phases complete:
   - If all phases `"completed"`: set extension `status` to `"completed"`
   - Otherwise: keep as `"in-progress"` or `"blocked"`
5. Add `lastUpdated` timestamp (ISO 8601 format: "2026-01-29T14:30:00Z")
6. Optionally add task-level details to the phase's `tasks` object:
   ```json
   "tasks": {
     "RouteHeader-table": {"status": "completed", "completedAt": "2026-01-29T14:30:00Z"},
     "RouteCard-page": {"status": "completed", "completedAt": "2026-01-29T14:35:00Z"}
   }
   ```

**Example Update:**
```json
{
  "lastUpdated": "2026-01-29T14:35:00Z",
  "extensions": {
    "NimbusCoreFoundation": {
      "objectRange": "80000-80799",
      "status": "in-progress",
      "blockedBy": [],
      "phases": {
        "Phase1-CoreDataModel": {
          "name": "Phase 1 - Core Data Model",
          "status": "completed",
          "blockedBy": [],
          "description": "GeneralSetup, enums, CountryRegion extension...",
          "tasks": {
            "GeneralSetup-table": {"status": "completed", "completedAt": "2026-01-29T10:00:00Z"},
            "ClimateZone-enum": {"status": "completed", "completedAt": "2026-01-29T10:15:00Z"},
            "City-table": {"status": "completed", "completedAt": "2026-01-29T11:00:00Z"}
          }
        },
        "Phase2-GuildCultural": {
          "name": "Phase 2 - Guild & Cultural Systems",
          "status": "not-started",
          "blockedBy": ["NimbusCoreFoundation.Phase1-CoreDataModel"],
          "description": "Guild tables, GuildMember, CultureAffinity...",
          "tasks": {}
        }
      }
    }
  }
}
```

**Commit Changes:**
After updating `build-progress.json`, commit your work:
```bash
git add .
git commit -m "Complete [Extension] Phase [N]: [Description]

- Implemented [list key objects/features]
- Validated against quality checklist
- Updated build-progress.json

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>"
```

### Step 7: Verify Progress and Select Next Task

Run the progress script again to confirm your update and identify next work:

```powershell
.\Get-BuildProgress.ps1
```

Verify:
- Completed phase no longer in "Next Actionable Tasks"
- Extension completion percentage increased
- New phases unblocked (if you completed a critical path phase)
- "Critical Path Analysis" updated

**If something looks wrong:**
- Double-check `build-progress.json` syntax (valid JSON)
- Verify `blockedBy` arrays reference correct phases (format: "ExtensionName.PhaseKey")
- Ensure phase status values are exact: `"not-started"`, `"in-progress"`, `"completed"`, `"blocked"`

## Dependency Chain Rules

**Critical: Always respect dependencies!**

1. **Nimbus Core Foundation Phase 1 is the starting point** (no dependencies)
2. **Never work on blocked phases** (check "blockedBy" arrays)
3. **Nimbus Core Foundation must complete before other AppSource extensions**
4. **All AppSource extensions must complete before Hero PTEs**
5. **Within an extension, phases are sequential** (Phase 2 blocked by Phase 1, etc.)

**Dependency Format:**
- `"blockedBy": ["ExtensionName.PhaseKey"]`
- Example: `"blockedBy": ["NimbusCoreFoundation.Phase1-CoreDataModel"]`
- A phase is unblocked when ALL dependencies have `status: "completed"`

**Cross-Extension Dependencies:**
- Nimbus Supply depends on Core Foundation Phase 1-2
- All Bran/Thorin PTEs depend on Nimbus Supply Phase 1
- Thorin's Ale Quality Tracking depends on Bran's Arcane Scroll Processing Phase 1 (shared preservation foundation)
- See "Integration Dependency Visualization" in each spec for full dependency graph

## Common Patterns and Best Practices

### Climate Zone Hierarchy (Core Foundation)
- **Realm (Country/Region):** Base climate zone for entire kingdom
- **City:** Optional local climate override (e.g., geothermal city in arctic realm)
- **Location:** Optional facility override (e.g., climate-controlled warehouse)
- **Logic:** Location → City → Realm (first non-blank value wins)

### City Code Linking Pattern
- PostCode table extended with `City Code` field
- Customer/Vendor/Location extended with `City Code` field
- When PostCode entered, auto-fill City Code from PostCode.City Code
- City Code links to City master table for full metadata (climate, trade hub status, coordinates)

### ApplicationArea Multi-Hero Pattern
- 'Nubimancy-Core' - Foundation features visible to all heroes
- 'Nubimancy-Logistics' - Bran-specific features (caravan routes, scroll processing)
- 'Nubimancy-Distribution' - Thorin-specific features (tavern network, ale quality)
- 'Nubimancy-Events' - Rini-specific features (tournaments, fighter tracking)
- 'Nubimancy-Enchantment' - Delyra-specific features (enchantment services, multi-planar work)
- 'Nubimancy-Conservation' - Weltina-specific features (creature care, habitat management)

### Lunar Cycle Integration (Core Foundation Phase 4)
- Two moons: Silvara (28-day cycle), Coprus (20-day cycle)
- BusinessImpactAlert types: RouteDanger, IngredientAvailability, CreatureBehavior, EnchantmentQuality
- Used by: Bran (route planning), Thorin (brewing timing), Delyra (enchantment quality), Weltina (creature behavior)
- LunarCycleEngine calculates phases, BusinessImpactCalculator determines business impacts

### Trade Compliance Pattern (Core Foundation Phase 3)
- TradeRestriction table: Item Category × Realm × Restriction Type (Prohibited, PermitRequired, Tariff)
- HeroEthicalRestriction table: Hero-specific overlays beyond legal requirements
- TradeComplianceEngine validates sales orders in real-time
- ApprovalEntry (BC 454) used for permit workflows (don't create custom approval tables)

## Troubleshooting

### "Phase still shows as blocked after completing dependency"
- Verify dependency phase marked `"completed"` in build-progress.json
- Check `blockedBy` array format: must be `["ExtensionName.PhaseKey"]`
- Run `Get-BuildProgress.ps1` to verify blocker logic

### "Object ID conflicts or out of range"
- Double-check spec "Object Range" section
- Verify no overlap with other extensions
- Each extension has exclusive range (e.g., Core = 80000-80799, Supply = 81000-81799)

### "Can't find integration point from another extension"
- Check if dependency extension/phase is complete
- Read "Integration Dependency Visualization" section in both specs
- Verify dependency declared in `build-progress.json` blockedBy array

### "Unclear business logic or calculation"
- Read "Test Scenarios" section for concrete examples
- Check "Quality Checklist - Code Quality" for formula documentation requirements
- Pause for clarification rather than guessing

### "UI not showing correctly for hero profile"
- Verify ApplicationArea set correctly in page definition
- Check Profile configuration in spec "Multi-Hero UI Pattern Implementation" section
- Ensure FastTab visibility uses ApplicationArea, not hard-coded Visible = false

## Example Full Workflow

**Scenario: Agent starting fresh project**

1. **Check Status:**
   ```powershell
   cd C:\Work\Nubimancy\NubimancyPencilSketch\.docs
   .\Get-BuildProgress.ps1
   ```
   Output: "Next Actionable Tasks: 1. NimbusCoreFoundation - Phase 1 - Core Data Model"

2. **Read Specification:**
   Open `appsource\NimbusCoreFoundation.md`, read Phase 1 section:
   - GeneralSetup table
   - Enum definitions (ClimateZone, RealmType, etc.)
   - CountryRegion extension
   - City master table
   - PostCode/Customer/Vendor/Location extensions

3. **Implement Phase 1:**
   Create files in `NubimancyPencilSketch\src\`:
   - `Enums\Enum80000.ClimateZone.al`
   - `Enums\Enum80001.RealmType.al`
   - `Tables\Table80000.GeneralSetup.al`
   - `Tables\TableExt80001.CountryRegion.al`
   - `Tables\Table80010.City.al`
   - `Tables\TableExt80011.PostCode.al`
   - `Pages\Page80000.GeneralSetup.al`
   - `Pages\Page80010.CityList.al`
   - (etc. per spec)

4. **Validate Against Checklist:**
   - ✓ All objects in 80000-80799 range
   - ✓ ClimateZone enum created before City table references it
   - ✓ Table relations: City."Country/Region Code" → Country/Region.Code
   - ✓ Field naming: "City Code", "Climate Zone" (with spaces per BC convention)
   - ✓ ApplicationArea = 'Nubimancy-Core' on all pages
   - ✓ Test scenario: Climate inheritance Realm → City → Location

5. **Update Progress:**
   Edit `build-progress.json`:
   ```json
   "Phase1-CoreDataModel": {
     "status": "completed",
     "tasks": {
       "Enums": {"status": "completed"},
       "GeneralSetup": {"status": "completed"},
       "City-table": {"status": "completed"}
     }
   }
   ```

6. **Commit:**
   ```bash
   git add .
   git commit -m "Complete Nimbus Core Foundation Phase 1: Core Data Model

   - Created GeneralSetup table and enum definitions
   - Implemented City master table with climate hierarchy
   - Extended CountryRegion, PostCode, Customer, Vendor, Location
   - Validated against quality checklist

   Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>"
   ```

7. **Verify and Continue:**
   ```powershell
   .\Get-BuildProgress.ps1
   ```
   Output: "Next Actionable Tasks: 1. NimbusCoreFoundation - Phase 2 - Guild & Cultural Systems"

8. **Repeat workflow for Phase 2...**

## Summary Checklist for Each Phase

- [ ] Run `Get-BuildProgress.ps1` to select unblocked task
- [ ] Read full specification for selected extension
- [ ] Identify phase details in "Implementation Sequence" section
- [ ] Clarify ambiguities if needed (read knowledge repo or ask user)
- [ ] Implement all objects listed for the phase
- [ ] Validate against "Quality Checklist" section
- [ ] Test against scenarios in "Test Scenarios" section
- [ ] Update `build-progress.json` with completed status
- [ ] Commit changes with descriptive message
- [ ] Run `Get-BuildProgress.ps1` to verify update and select next task

## Getting Help

**If you encounter issues:**
1. Re-read the specification "Integration Points" section
2. Check `build-progress.json` for dependency status
3. Review Core Foundation spec for shared patterns (climate, city, guild, lunar, trade compliance)
4. Use AskUserQuestion tool for clarification
5. Reference Business Central AL documentation for BC-specific patterns

**Remember:** It's better to pause for clarification than to implement incorrectly. The specifications are comprehensive, but ambiguities may exist. Always validate your understanding before proceeding with implementation.

---

**Project Goal:** Build a complete multi-hero fantasy ERP system with 19 extensions, 114 phases, spanning 33,800 AL objects. This is a large, complex project requiring careful attention to dependencies, integration points, and cross-extension coordination. Follow these instructions systematically, and you'll successfully deliver the Nubimancy vision.
