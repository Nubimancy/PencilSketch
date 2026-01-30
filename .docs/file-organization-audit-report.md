# File Organization Audit Report

**Date:** 2026-01-30
**Project:** Nubimancy Pencil Sketch
**Issue:** AL files organized by build phases instead of functional modules

---

## Executive Summary

The project build instructions specify that AL files should be organized by **functional module** (matching their namespace), but 11 out of 19 extensions have their files organized by **build phases** instead.

**Impact:**
- **338 AL files** across 11 extensions need reorganization
- File paths don't match namespace structure
- Violates guidelines in [build-sketch.instructions.md](.docs/build-sketch.instructions.md) lines 88-120

---

## Organization Guidelines (from build instructions)

According to `.docs/build-sketch.instructions.md`, files should be organized as:

```
src/
├── Geographic/          # namespace Nubimancy.[Extension].Geographic
├── Guild/               # namespace Nubimancy.[Extension].Guild
├── Trade/               # namespace Nubimancy.[Extension].Trade
└── Lunar/               # namespace Nubimancy.[Extension].Lunar
```

**NOT** as:
```
src/
├── Phase1-CoreDataModel/
├── Phase2-GuildCultural/
└── Phase3-TradeCompliance/
```

---

## Extensions Needing Reorganization

| Extension | Files | Modules | Status |
|-----------|-------|---------|--------|
| ThorinTavernNetworkRelationshipManagement | 40 | 7 | NEEDS REORGANIZATION |
| BranArcaneScrollProcessing | 38 | 4 | NEEDS REORGANIZATION |
| WeltinaPatronAuctionManagement | 35 | 6 | NEEDS REORGANIZATION |
| ThorinDwarvenAleQualityTracking | 33 | 6 | NEEDS REORGANIZATION |
| WeltinaAdvancedCreatureCareProtocols | 31 | 6 | NEEDS REORGANIZATION |
| DelyraEnchantmentRefreshServices | 30 | 6 | NEEDS REORGANIZATION |
| DelyraPortalShopManagement | 29 | 6 | NEEDS REORGANIZATION |
| RiniDimensionalTournamentBrackets | 28 | 5 | NEEDS REORGANIZATION |
| DelyraMultiplanarWorkCenters | 28 | 6 | NEEDS REORGANIZATION |
| RiniFighterProgressionAnalytics | 26 | 6 | NEEDS REORGANIZATION |
| RiniMultiRealmSportsBroadcasting | 20 | 6 | PARTIAL (62 files OK, 20 in phases) |

**Total:** 338 files across 11 extensions

---

## Extensions Already Correctly Organized

The following extensions are already organized by functional modules:

- **NimbusCoreFoundation** - Geographic, Guild, Trade, Lunar, Setup, etc.
- **NimbusSupply** - Route, Logistics, Warehouse, Integration, etc.
- **NimbusExhibition** - Event, Facility, Education, CRM, etc.
- **NimbusManufacturing** - Production, Quality, CustomOrder, Retail, etc.
- **BranMysticalRoutePlanning** - Route, Geographic, Portal, Tracking, etc.
- **BranCaravanFestivalCoordination** - Opportunity, Profitability, Compliance, etc.
- **ThorinCommunityEventOrchestration** - (organized by object type, acceptable)
- **WeltinaMultiHabitatManagement** - Habitat, Education, Research, Warden, etc.

---

## Example: BranArcaneScrollProcessing

### Current Organization (INCORRECT)
```
src/
├── Phase1-ClimatePreservation/
│   ├── Enums/
│   ├── Tables/
│   └── Pages/
├── Phase2-ScryingIntegration/
├── Phase3-PreservationMonitoring/
├── Phase4-ScrollOrderProcessing/
└── Phase5-MultiHeroIntegration/
```

### Correct Organization (from namespaces)
```
src/
├── Climate/              # 15 files with namespace Nubimancy.ArcaneScroll.Climate
├── Scrying/              # 8 files with namespace Nubimancy.ArcaneScroll.Scrying
├── ScrollOrder/          # 10 files with namespace Nubimancy.ArcaneScroll.ScrollOrder
└── Integration/          # 5 files with namespace Nubimancy.ArcaneScroll.Integration
```

### Sample File Mappings

| Current Path | Namespace | Should Be |
|--------------|-----------|-----------|
| `src/Phase1-ClimatePreservation/Tables/ClimateZone.Table.al` | `Nubimancy.ArcaneScroll.Climate` | `src/Climate/ClimateZone.Table.al` |
| `src/Phase2-ScryingIntegration/Tables/ScryingServiceProvider.Table.al` | `Nubimancy.ArcaneScroll.Scrying` | `src/Scrying/ScryingServiceProvider.Table.al` |
| `src/Phase4-ScrollOrderProcessing/Codeunits/ScrollParser.Codeunit.al` | `Nubimancy.ArcaneScroll.ScrollOrder` | `src/ScrollOrder/ScrollParser.Codeunit.al` |

---

## Module Breakdown by Extension

### BranArcaneScrollProcessing
- **Climate** (15 files) - Climate preservation, monitoring
- **Scrying** (8 files) - Scrying integration, service providers
- **ScrollOrder** (10 files) - Scroll order processing, authentication
- **Integration** (5 files) - Multi-hero integration

### DelyraEnchantmentRefreshServices
- **CoreModel** (10 files) - Core refresh data model
- **Process** (6 files) - Refresh process management
- **Degradation** (4 files) - Degradation tracking
- **Material** (4 files) - Rare material management
- **Contract** (3 files) - Service contract lifecycle
- **Integration** (3 files) - Cross-PTE integration

### DelyraMultiplanarWorkCenters
- **Foundation** (11 files) - Dimensional foundation
- **Resources** (6 files) - Resource tracking
- **Scheduling** (4 files) - Temporal scheduling
- **Quality** (3 files) - Quality assurance
- **Stability** (2 files) - Material stability
- **Integration** (2 files) - Shop integration

### DelyraPortalShopManagement
- **Gateway** (10 files) - Gateway infrastructure
- **Optimization** (6 files) - Location optimization
- **Customer** (4 files) - Customer service
- **Transfer** (4 files) - Transfer operations
- **Inventory** (3 files) - Cross-shop inventory
- **Integration** (2 files) - Cross-PTE integration

### RiniDimensionalTournamentBrackets
- **Arena** (7 files) - Arena master data
- **Structure** (7 files) - Tournament structure
- **Match** (6 files) - Match management
- **Qualification** (6 files) - Qualification system
- **Integration** (2 files) - Cross-PTE integration

### RiniFighterProgressionAnalytics
- **FighterProfile** (6 files) - Fighter profile
- **CareerTransition** (6 files) - Career transition
- **SkillTranslation** (4 files) - Skill translation
- **HealthInjury** (4 files) - Health & injury tracking
- **PerformanceAnalytics** (3 files) - Performance analytics
- **Mentorship** (3 files) - Mentorship programs

### RiniMultiRealmSportsBroadcasting
- **Narrative** (23 files, 8 in phases) - Season narrative
- **Promotion** (18 files, 5 in phases) - Cultural event promotion
- **Communication** (14 files, 3 in phases) - Cross-arena communication
- **Portal** (13 files, 4 in phases) - Portal coordination
- **Enums** (8 files, all OK)
- **Integration** (6 files, all OK)

### ThorinDwarvenAleQualityTracking
- **Quality** (11 files) - Batch quality tracking
- **BarrelTracking** (7 files) - Barrel asset tracking
- **AleType** (6 files) - Ale type compatibility
- **Preservation** (5 files) - Preservation monitoring
- **Brewery** (3 files) - Brewery partner management
- **Reenchantment** (1 file) - Reenchantment coordination

### ThorinTavernNetworkRelationshipManagement
- **TavernProfile** (13 files) - Tavern profiles
- **AleboundCourier** (7 files) - Alebound courier integration
- **CaskwardenHub** (7 files) - Caskwarden hub
- **AleCuration** (4 files) - Ale curation
- **Foundation** (4 files) - Foundation tables
- **PartnershipTier** (3 files) - Partnership tier management
- **CrossPTE** (2 files) - Cross-PTE integration

### WeltinaAdvancedCreatureCareProtocols
- **Species** (11 files) - Species data model
- **Tracking** (6 files) - Creature tracking core
- **Veterinary** (5 files) - Health & veterinary care
- **Breeding** (3 files) - Breeding management
- **Feeding** (3 files) - Feeding & care operations
- **Integration** (3 files) - Cross-PTE integration

### WeltinaPatronAuctionManagement
- **Auction** (11 files) - Auction management
- **Patronage** (8 files) - Patronage foundation
- **Sustainability** (6 files) - Sustainability tracking
- **Provenance** (4 files) - Provenance verification
- **Compliance** (3 files) - Regulatory compliance
- **Reporting** (3 files) - Reporting & analytics

---

## Recommended Approach

The suggested approach is to:

1. **Review** the detailed inventory in [file-organization-inventory.tsv](.docs/file-organization-inventory.tsv)
2. **Generate** reorganization scripts using the automated tooling
3. **Execute** reorganization extension-by-extension
4. **Verify** compilation after each extension
5. **Commit** changes with clear commit messages

### Automation Available

Scripts have been created to assist with reorganization:
- [file-organization-audit.ps1](.docs/file-organization-audit.ps1) - PowerShell audit tool
- [generate-file-inventory.sh](.docs/generate-file-inventory.sh) - Bash inventory generator
- [analyze-inventory.sh](.docs/analyze-inventory.sh) - Summary analysis

---

## Next Steps

**User Decision Required:**

Would you like to proceed with reorganizing these files? The reorganization can be done:

1. **All at once** - Reorganize all 11 extensions in one operation
2. **Extension by extension** - Reorganize one extension at a time with verification
3. **Generate scripts only** - Create reorganization scripts for manual review/execution
4. **Selective** - Choose specific extensions to reorganize first

---

## Files Generated

- [file-organization-audit-report.md](.docs/file-organization-audit-report.md) - This report
- [file-organization-inventory.tsv](.docs/file-organization-inventory.tsv) - Detailed file-by-file inventory (338 rows)
- [file-organization-audit.ps1](.docs/file-organization-audit.ps1) - PowerShell audit script
- [generate-file-inventory.sh](.docs/generate-file-inventory.sh) - Bash inventory script
- [analyze-inventory.sh](.docs/analyze-inventory.sh) - Analysis script
