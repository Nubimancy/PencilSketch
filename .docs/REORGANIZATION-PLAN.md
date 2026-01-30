# File Reorganization Plan

**Date:** 2026-01-30
**Issue:** AL files organized by build phases instead of functional modules
**Scope:** 338 files across 11 extensions

---

## Problem Statement

The build instructions ([build-sketch.instructions.md](.docs/build-sketch.instructions.md), lines 88-120) specify that AL files should be organized by **functional module** matching their namespace declarations.

However, 11 extensions have their files organized by **build phases** (e.g., `Phase1-CoreDataModel`, `Phase2-GuildCultural`) instead of by functional modules (e.g., `Geographic`, `Guild`, `Trade`).

### Example

**Current (INCORRECT):**
```
BranArcaneScrollProcessing/src/
├── Phase1-ClimatePreservation/
│   ├── Enums/
│   ├── Tables/
│   └── Pages/
├── Phase2-ScryingIntegration/
└── Phase4-ScrollOrderProcessing/
```

**Should be (CORRECT):**
```
BranArcaneScrollProcessing/src/
├── Climate/
│   ├── ClimateZone.Table.al
│   ├── ClimateSensitivity.Enum.al
│   └── ClimateZoneSetup.Page.al
├── Scrying/
│   ├── ScryingServiceProvider.Table.al
│   └── ScryingIntegration.Codeunit.al
└── ScrollOrder/
    ├── ScrollParser.Codeunit.al
    └── ScrollOrderCard.Page.al
```

---

## Scope

### Extensions Requiring Reorganization

| # | Extension | Files | Modules | Complexity |
|---|-----------|-------|---------|------------|
| 1 | ThorinTavernNetworkRelationshipManagement | 40 | 7 | High |
| 2 | BranArcaneScrollProcessing | 38 | 4 | Medium |
| 3 | WeltinaPatronAuctionManagement | 35 | 6 | Medium |
| 4 | ThorinDwarvenAleQualityTracking | 33 | 6 | Medium |
| 5 | WeltinaAdvancedCreatureCareProtocols | 31 | 6 | Medium |
| 6 | DelyraEnchantmentRefreshServices | 30 | 6 | Medium |
| 7 | DelyraPortalShopManagement | 29 | 6 | Medium |
| 8 | RiniDimensionalTournamentBrackets | 28 | 5 | Medium |
| 9 | DelyraMultiplanarWorkCenters | 28 | 6 | Medium |
| 10 | RiniFighterProgressionAnalytics | 26 | 6 | Medium |
| 11 | RiniMultiRealmSportsBroadcasting | 20 | 6 | Low (62 files already OK) |

**Total:** 338 files

### Extensions Already Correct

These 8 extensions are already organized correctly:
- NimbusCoreFoundation
- NimbusSupply
- NimbusExhibition
- NimbusManufacturing
- BranMysticalRoutePlanning
- BranCaravanFestivalCoordination
- ThorinCommunityEventOrchestration
- WeltinaMultiHabitatManagement

---

## Reorganization Approach

### Phase 1: Review & Verification (Completed ✓)

1. ✓ Reviewed build instructions
2. ✓ Generated comprehensive file inventory
3. ✓ Identified all files needing reorganization
4. ✓ Mapped current paths to correct paths based on namespaces

**Outputs:**
- [file-organization-audit-report.md](.docs/file-organization-audit-report.md) - Detailed audit report
- [file-organization-inventory.tsv](.docs/file-organization-inventory.tsv) - Complete file inventory (338 rows)

### Phase 2: Automated Reorganization (Ready to Execute)

**Tool:** [reorganize-files.sh](.docs/reorganize-files.sh)

**Features:**
- Reads inventory TSV file
- Creates module directories based on namespace declarations
- Moves files from Phase folders to module folders
- Uses `git mv` when possible (preserves history)
- Cleans up empty Phase directories after reorganization
- Dry-run mode by default (safe preview)

**Safety:**
- Runs in dry-run mode by default (no changes)
- Checks for file existence before moving
- Skips files if target already exists
- Provides detailed summary of all operations

**Usage:**
```bash
# Preview what would be done (safe, no changes)
.docs/reorganize-files.sh

# Actually execute reorganization
DRY_RUN=false .docs/reorganize-files.sh
```

### Phase 3: Verification (After Reorganization)

After reorganization, verify:

1. **Compilation** - Ensure all extensions still compile
2. **Git History** - Verify `git mv` preserved file history
3. **Phase Folders** - Confirm all Phase folders are removed
4. **Module Folders** - Confirm files are in correct module folders

### Phase 4: Commit Changes

After successful verification:

```bash
git add .
git commit -m "Reorganize AL files from phase-based to module-based structure

- Reorganized 338 files across 11 extensions
- Files now organized by functional module matching namespace
- Phase1-6 folders replaced with functional module folders
- Complies with build-sketch.instructions.md guidelines

Affected extensions:
- BranArcaneScrollProcessing (38 files -> 4 modules)
- DelyraEnchantmentRefreshServices (30 files -> 6 modules)
- DelyraMultiplanarWorkCenters (28 files -> 6 modules)
- DelyraPortalShopManagement (29 files -> 6 modules)
- RiniDimensionalTournamentBrackets (28 files -> 5 modules)
- RiniFighterProgressionAnalytics (26 files -> 6 modules)
- RiniMultiRealmSportsBroadcasting (20 files -> 6 modules)
- ThorinDwarvenAleQualityTracking (33 files -> 6 modules)
- ThorinTavernNetworkRelationshipManagement (40 files -> 7 modules)
- WeltinaAdvancedCreatureCareProtocols (31 files -> 6 modules)
- WeltinaPatronAuctionManagement (35 files -> 6 modules)

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>"
```

---

## Detailed Module Mappings

### BranArcaneScrollProcessing (38 files → 4 modules)

**Current Structure:**
- Phase1-ClimatePreservation (15 files)
- Phase2-ScryingIntegration (8 files)
- Phase3-PreservationMonitoring (included in Climate)
- Phase4-ScrollOrderProcessing (10 files)
- Phase5-MultiHeroIntegration (5 files)

**New Structure:**
- **Climate/** (15 files) - Climate preservation, monitoring, compatibility
- **Scrying/** (8 files) - Scrying service integration
- **ScrollOrder/** (10 files) - Scroll order processing, authentication
- **Integration/** (5 files) - Multi-hero integration

### DelyraEnchantmentRefreshServices (30 files → 6 modules)

**New Structure:**
- **CoreModel/** (10 files) - Core refresh data structures
- **Process/** (6 files) - Refresh process management
- **Degradation/** (4 files) - Degradation tracking
- **Material/** (4 files) - Rare material management
- **Contract/** (3 files) - Service contract lifecycle
- **Integration/** (3 files) - Cross-PTE integration

### ThorinTavernNetworkRelationshipManagement (40 files → 7 modules)

**New Structure:**
- **TavernProfile/** (13 files) - Tavern profiles and management
- **AleboundCourier/** (7 files) - Alebound courier integration
- **CaskwardenHub/** (7 files) - Caskwarden hub functionality
- **AleCuration/** (4 files) - Ale curation and selection
- **Foundation/** (4 files) - Foundation tables and setup
- **PartnershipTier/** (3 files) - Partnership tier management
- **CrossPTE/** (2 files) - Cross-PTE integration

### Other Extensions

See [file-organization-audit-report.md](.docs/file-organization-audit-report.md) for complete module breakdowns of all 11 extensions.

---

## Risk Assessment

### Low Risk

- **Namespace declarations** - No changes needed, files already have correct namespaces
- **File contents** - No code changes required
- **Git history** - Using `git mv` preserves file history
- **Compilation** - Moving files doesn't affect AL compilation (namespaces unchanged)

### Medium Risk

- **IDE integrations** - VS Code may need workspace reload after reorganization
- **Manual references** - Documentation or scripts with hard-coded paths may need updates
- **Merge conflicts** - If work in progress, may create merge issues

### Mitigation

- Run in dry-run mode first to preview
- Reorganize one extension at a time if preferred
- Verify compilation after each extension
- Commit after each extension for easier rollback if needed

---

## Options for Execution

### Option 1: All at Once (Recommended)

Execute the reorganization script once for all 11 extensions.

**Pros:**
- Single commit with complete reorganization
- Fastest approach
- Clean git history

**Cons:**
- Larger change, harder to review if issues arise

**Steps:**
```bash
# Preview
.docs/reorganize-files.sh

# Execute
DRY_RUN=false .docs/reorganize-files.sh

# Verify compilation (all extensions)
# ... compile/build commands ...

# Commit
git add .
git commit -m "Reorganize AL files from phase-based to module-based structure"
```

### Option 2: Extension by Extension

Reorganize extensions one at a time with verification between each.

**Pros:**
- Safer, easier to identify issues
- Can verify compilation after each extension
- Granular commits for easier review

**Cons:**
- More time-consuming
- Multiple commits

**Steps:**
```bash
# Modify reorganize-files.sh to process single extension
# OR manually run git mv commands per extension

# For each extension:
1. Reorganize files
2. Verify compilation
3. Commit
4. Move to next extension
```

### Option 3: Generate Scripts for Manual Review

Generate individual shell scripts for manual review before execution.

**Pros:**
- Maximum control
- Can review exact commands before execution
- Can customize per extension

**Cons:**
- Most time-consuming
- More manual work

---

## Files & Tools Provided

### Documentation
- [file-organization-audit-report.md](.docs/file-organization-audit-report.md) - Comprehensive audit report
- [REORGANIZATION-PLAN.md](.docs/REORGANIZATION-PLAN.md) - This file (execution plan)

### Data
- [file-organization-inventory.tsv](.docs/file-organization-inventory.tsv) - Complete file inventory (338 rows)

### Scripts
- [reorganize-files.sh](.docs/reorganize-files.sh) - Main reorganization script
- [generate-file-inventory.sh](.docs/generate-file-inventory.sh) - Regenerate inventory if needed
- [analyze-inventory.sh](.docs/analyze-inventory.sh) - Summary analysis

### Audit Scripts
- [file-organization-audit.ps1](.docs/file-organization-audit.ps1) - PowerShell version (Windows)

---

## Next Steps

**Please choose one of the following:**

1. **Execute Option 1** - Run reorganization for all extensions at once
2. **Execute Option 2** - Reorganize extensions one-by-one with verification
3. **Execute Option 3** - Generate individual scripts for manual review
4. **Review first** - Review the inventory TSV file before deciding
5. **Custom approach** - Suggest a different approach

---

## Questions?

If you need clarification on:
- Which extensions to prioritize
- How the reorganization script works
- What verification steps to perform after reorganization
- How to handle edge cases

Please ask before proceeding.

---

**Ready to execute when you are!**
