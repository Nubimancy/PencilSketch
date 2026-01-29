# Nimbus Manufacturing - Extension Feature Spec

- **Object Range:** 83,000-83,799
- **Dependencies:** Nimbus Core Foundation
- **Purpose:** Advanced manufacturing planning with retail integration for Delyra's business

## Features

### Production Planning & Scheduling
- Production order management with status lifecycle
- Production scheduling with capacity constraints
- Batch production support
- Custom/make-to-order production workflows
- Production order priority management

### Bill of Materials Management
- Multi-level BOM definitions
- BOM versioning for different product variants
- Component availability checking
- BOM cost rollup calculations
- Substitute component management

### Work Center & Resource Management
- Work center definitions with capacity and capability
- Work center scheduling and load balancing
- Machine/equipment tracking
- Work center cost rates
- Maintenance scheduling

### Quality Control & Testing
- Quality checkpoint definitions within production process
- Quality measurement recording
- Pass/fail criteria and threshold management
- Quality incident tracking
- Certification generation from quality results

### Custom Order & Commission Management
- Custom order intake with specification capture
- Quote generation for bespoke work
- Commission tracking through production lifecycle
- Client approval workflows at key milestones
- Deposit and milestone billing

### Multi-Location Retail Integration
- Multi-location inventory management for retail
- Location-specific product catalog management
- Cross-location inventory visibility and transfer
- Retail sales order processing
- Location demand analysis

## Objects

### Tables
- ManufacturingSetup - Module configuration
- QualityCheckpoint - Quality check definitions
- QualityMeasurement - Recorded quality readings
- QualityIncident - Quality failure records
- CustomOrder - Custom commission master data
- CustomOrderSpecification - Detailed specifications per commission
- RetailLocationProfile - Retail location configuration

### Table Extensions (Using BC Native Tables)
- ProductionOrder (BC 5405) - Extend with magical manufacturing fields, custom order reference
- ProductionOrderLine (BC 5406) - Extend with quality checkpoint requirements, enchantment specifications
- ProductionBOMHeader (BC 99000771) - Extend with version tracking, magical component classification
- ProductionBOMLine (BC 99000772) - Extend with substitute management, magical property inheritance
- WorkCenter (BC 99000754) - Extend with capability tags, maintenance schedule, multi-location support
- ProdOrderRoutingLine (BC 5409) - Extend with time tracking, quality gate integration

### Enums
- ProductionOrderStatus - Planned, Released, InProgress, Completed, Cancelled
- QualityResult - Pass, Fail, ConditionalPass, Retest
- CustomOrderStatus - Inquiry, Quoted, Approved, InProduction, Completed, Delivered
- WorkCenterStatus - Operational, Maintenance, Offline

### Additional Table Extensions
- Item (BC 27) - Add production category, quality requirements, retail display data, enchantment classification
- Location (BC 14) - Add retail profile, demand pattern data, workshop type classification

### Pages
- ManufacturingSetup (Card) - Module configuration
- ProductionOrderList (List) - Browse production orders
- ProductionOrderCard (Card) - Production order detail with BOM and quality
- BOMList (List) - Browse BOMs
- BOMCard (Card) - BOM detail with components
- WorkCenterList (List) - Browse work centers
- WorkCenterCard (Card) - Work center detail with schedule
- WorkCenterSchedule (Page) - Visual work center scheduling
- QualityDashboard (Page) - Quality overview across production
- CustomOrderList (List) - Browse custom commissions
- CustomOrderCard (Card) - Commission detail with specs and milestones
- RetailLocationList (List) - Browse retail locations

### Codeunits
- ProductionOrderManager - Production order lifecycle operations
- BOMManagement - BOM operations and cost rollup
- WorkCenterScheduler - Capacity planning and scheduling
- QualityControlEngine - Quality checkpoint processing and certification
- CustomOrderProcessor - Commission lifecycle management
- RetailInventoryManager - Multi-location retail inventory operations

## Implementation Sequence

This extension builds on Nimbus Core Foundation and must be built after City Registry, Guild System, and Cultural Commerce systems are complete.

### Build Order
1. **Phase 1 - Core Manufacturing Data Model**
   - ManufacturingSetup table and configuration page
   - Enum definitions (ProductionOrderStatus, QualityResult, CustomOrderStatus, WorkCenterStatus)
   - Item extension with production category, quality requirements, retail display data, enchantment classification
   - Location extension with retail profile, demand pattern data, workshop type classification

2. **Phase 2 - Production Planning & BOM Management**
   - ProductionOrder extension (BC 5405) with magical manufacturing fields, custom order reference
   - ProductionOrderLine extension (BC 5406) with quality checkpoint requirements, enchantment specifications
   - ProductionBOMHeader extension (BC 99000771) with version tracking, magical component classification
   - ProductionBOMLine extension (BC 99000772) with substitute management, magical property inheritance
   - ProductionOrderManager, BOMManagement codeunits
   - ProductionOrderList, ProductionOrderCard, BOMList, BOMCard pages

3. **Phase 3 - Work Center & Resource Management**
   - WorkCenter extension (BC 99000754) with capability tags, maintenance schedule, multi-location support
   - ProdOrderRoutingLine extension (BC 5409) with time tracking, quality gate integration
   - WorkCenterScheduler codeunit
   - WorkCenterList, WorkCenterCard, WorkCenterSchedule pages
   - Integration with Nimbus Core Guild System for workshop staff assignments

4. **Phase 4 - Quality Control & Testing**
   - QualityCheckpoint, QualityMeasurement, QualityIncident tables
   - QualityControlEngine codeunit
   - QualityDashboard page
   - Integration with production routing for quality gates

5. **Phase 5 - Custom Order & Commission Management**
   - CustomOrder, CustomOrderSpecification tables
   - CustomOrderProcessor codeunit
   - CustomOrderList, CustomOrderCard pages
   - Client approval workflows, deposit and milestone billing integration

6. **Phase 6 - Multi-Location Retail Integration**
   - RetailLocationProfile table
   - RetailInventoryManager codeunit
   - RetailLocationList page
   - ApplicationArea = 'Nubimancy-Workshop' for Delyra-specific features
   - Profile configurations for workshop vs retail operations
   - FastTab organization on Item Card, Location Card, Production Order Card

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Guild System)
- Nimbus Core Cultural Commerce Rules (for location-specific retail compliance)

### Blocks These Extensions
- Delyra's Enchantment Services PTE (requires Production Planning, Phase 2)
- Delyra's Enchantment Refresh System PTE (requires Quality Control, Phase 4)
- Delyra's Portal Shop Network PTE (requires Multi-Location Retail, Phase 6)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 83,000-83,799
- [ ] ProductionOrder extension (BC 5405) properly references custom order and magical manufacturing fields
- [ ] ProductionBOMHeader/Line extensions (BC 99000771/772) follow BC BOM versioning patterns
- [ ] WorkCenter extension (BC 99000754) includes capability tags for multi-location support
- [ ] QualityCheckpoint table linked to ProdOrderRoutingLine for quality gate integration
- [ ] CustomOrder table has proper validation for client approval workflows
- [ ] All enum values clearly named (avoid abbreviations)
- [ ] Table relations defined: QualityMeasurement → QualityCheckpoint, CustomOrderSpecification → CustomOrder

### Business Logic Quality
- [ ] ProductionOrderManager validates component availability before releasing production orders
- [ ] BOMManagement calculates cost rollup correctly across multi-level BOMs
- [ ] WorkCenterScheduler detects capacity conflicts and load balancing across work centers
- [ ] QualityControlEngine enforces pass/fail criteria and generates certifications
- [ ] CustomOrderProcessor validates client approval at key milestones before proceeding
- [ ] RetailInventoryManager analyzes demand patterns and suggests inventory transfers

### Integration Quality
- [ ] ProductionOrder extension uses BC native production order lifecycle (BC 5405), not custom production table
- [ ] ProductionBOMHeader/Line use BC native BOM structure (BC 99000771/772)
- [ ] WorkCenter extension uses BC native work center (BC 99000754)
- [ ] Item extension (BC 27) used for production metadata, not custom item table
- [ ] Location extension (BC 14) used for retail profile, leveraging City Code from Core Foundation
- [ ] Quality checkpoints integrated with BC routing lines for production flow

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Workshop' for Delyra-specific enchantment features
- [ ] ApplicationArea = 'Nubimancy-Core' for shared manufacturing features
- [ ] Production Order Card has "Quality Control" FastTab with checkpoint status
- [ ] BOM Card has "Component Substitutes" ListPart for alternate materials
- [ ] Work Center Card has "Scheduling Calendar" visual capacity planning component
- [ ] Custom Order Card has "Client Approvals" workflow status with milestone tracking
- [ ] Item Card has "Production & Enchantment" FastTab with quality requirements, retail display data

### Code Quality
- [ ] BOMManagement handles multi-level BOM explosions with magical property inheritance
- [ ] WorkCenterScheduler calculates load balancing with maintenance downtime considered
- [ ] QualityControlEngine documents pass/fail threshold calculations with examples
- [ ] CustomOrderProcessor handles deposit collection and milestone billing correctly
- [ ] Error messages reference specific production orders/work centers ("Production Order 'ENCH-001' blocked: Component 'Moonstone' unavailable")

### Testing Readiness
- [ ] Test scenarios for multi-level BOM cost rollup
- [ ] Test scenarios for work center capacity conflicts and scheduling
- [ ] Test scenarios for quality gate failures and production order blocking
- [ ] Sample data: 10+ production orders, 20+ BOMs (5 multi-level), 5+ work centers

## Integration Dependency Visualization

```
Nimbus Manufacturing (83,000-83,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Retail location planning, workshop geographic data, climate zones
│   ├── Guild System → Used for: Workshop staff coordination, enchanter certifications, quality inspector assignments
│   ├── Cultural Commerce Rules → Used for: Location-specific retail compliance, restricted enchantment types per realm
│   └── Lunar Cycle Tracker → Used for: Enchantment timing optimization, ingredient availability for magical production
│
├── Extends BC Native Tables
│   ├── ProductionOrder (BC 5405) → Add: Magical manufacturing fields, custom order reference
│   ├── ProductionOrderLine (BC 5406) → Add: Quality checkpoint requirements, enchantment specifications
│   ├── ProductionBOMHeader (BC 99000771) → Add: Version tracking, magical component classification
│   ├── ProductionBOMLine (BC 99000772) → Add: Substitute management, magical property inheritance
│   ├── WorkCenter (BC 99000754) → Add: Capability tags, maintenance schedule, multi-location support
│   ├── ProdOrderRoutingLine (BC 5409) → Add: Time tracking, quality gate integration
│   ├── Item (BC 27) → Add: Production category, quality requirements, retail display data, enchantment classification
│   └── Location (BC 14) → Add: Retail profile, demand pattern data, workshop type classification
│
└── Consumed By: Hero PTEs (Delyra)
    ├── Delyra's Enchantment Services (53,000-53,799)
    │   └── Uses: ProductionOrder/BOM for enchantment recipes, WorkCenter for enchantment workstations
    ├── Delyra's Enchantment Refresh System (54,000-54,799)
    │   └── Uses: QualityCheckpoint for enchantment degradation detection, CustomOrder for refresh commissions
    └── Delyra's Portal Shop Network (55,000-55,799)
        └── Uses: RetailLocationProfile for portal shop configuration, RetailInventoryManager for cross-location inventory
```

## Test Scenarios

### Scenario 1: Multi-Level BOM Cost Rollup
**Given:** Item "Enchanted Staff" has BOM with components:
  - "Oak Shaft" (cost = 10 gold)
  - "Crystal Focus" (cost = 50 gold, which itself has BOM: "Raw Crystal" 30g + "Cutting Service" 20g)
  - "Enchantment Rune" (cost = 100 gold)
**When:** BOMManagement calculates cost rollup for "Enchanted Staff"
**Then:** System returns total cost = 160 gold (10 + 50 + 100)
**And:** BOM exploded view shows all levels: Oak Shaft (10g), Raw Crystal (30g), Cutting Service (20g), Enchantment Rune (100g)

### Scenario 2: Component Substitute Management
**Given:** BOM for "Fire Enchantment" has primary component "Ember Essence" (cost = 80 gold)
**And:** Substitute component "Flame Shard" (cost = 60 gold) defined with 90% effectiveness
**And:** "Ember Essence" current stock = 0, "Flame Shard" current stock = 10
**When:** ProductionOrderManager releases production order for "Fire Enchantment"
**Then:** System suggests substitute "Flame Shard" with warning "90% effectiveness, may reduce enchantment quality"
**And:** User can approve substitute and proceed with production

### Scenario 3: Work Center Capacity Conflict and Scheduling
**Given:** Work Center "Enchantment Station 1" has capacity = 8 hours/day
**And:** Existing production order "ENCH-001" scheduled on 2025-06-15, duration = 6 hours (10:00-16:00)
**When:** User attempts to schedule production order "ENCH-002" on same day, duration = 4 hours
**Then:** WorkCenterScheduler calculates available capacity = 2 hours (8 - 6)
**And:** System displays error "Insufficient capacity on 2025-06-15. ENCH-002 requires 4 hours, only 2 hours available."
**And:** System suggests alternative dates: "2025-06-16 (8 hours available)"

**Given:** User reschedules ENCH-002 to 2025-06-16
**Then:** System confirms scheduling (no conflict)

### Scenario 4: Quality Gate Failure Blocking Production
**Given:** Production order "ENCH-003" has QualityCheckpoint "Mana Resonance Test" at routing step 3
**And:** Pass criteria: Resonance >= 80%
**And:** Production reaches step 3, QualityMeasurement records Resonance = 65%
**When:** QualityControlEngine evaluates checkpoint
**Then:** System blocks production order with status = "Quality Hold"
**And:** QualityIncident created: "Mana Resonance below threshold (65% < 80%)"
**And:** Production order requires rework or approval to continue

**Given:** Rework performed, new QualityMeasurement = 85%
**Then:** System releases quality hold, production order status = "In Progress"

### Scenario 5: Custom Order Client Approval Workflow
**Given:** CustomOrder "COMM-2025-001" for "Bespoke Portal Enchantment"
**And:** Milestone 1 "Design Approval" requires client approval before production starts
**And:** CustomOrderSpecification completed by designer
**When:** CustomOrderProcessor requests client approval
**Then:** System sends notification to client, CustomOrder status = "Pending Approval"

**Given:** Client approves design
**Then:** CustomOrderProcessor advances to Milestone 2 "Production", creates ProductionOrder "ENCH-004"
**And:** System triggers deposit billing (e.g., 30% of total order value)

### Scenario 6: Lunar Cycle Integration for Enchantment Timing (Nimbus Core Integration)
**Given:** Production order "ENCH-005" for "Moonlight Cloak" enchantment
**And:** Optimal enchantment quality requires Silvara Full Moon phase
**And:** Current Silvara phase = Waning Crescent (5 days until Full Moon)
**When:** User reviews production order
**Then:** System displays alert "Optimal enchantment window: Full Moon in 5 days (2025-06-20)"
**And:** WorkCenterScheduler suggests scheduling production for 2025-06-20

**Given:** User schedules production for Full Moon date
**Then:** Quality potential increases (e.g., +10% mana resonance bonus documented in production notes)

### Scenario 7: Retail Location Demand Analysis and Inventory Transfer
**Given:** Retail Location "Portal Shop - Capital City" has RetailLocationProfile with demand pattern = "High Traffic"
**And:** Current stock of Item "Standard Enchantment Kit" = 2 units (below reorder point = 10)
**And:** Retail Location "Portal Shop - Remote Village" has 20 units of same item (low demand pattern)
**When:** RetailInventoryManager runs demand analysis
**Then:** System suggests transfer order: Move 10 units from Remote Village to Capital City
**And:** Transfer suggestion includes rationale: "Capital City demand 5x higher, prevent stockout"

### Scenario 8: Cultural Commerce Compliance for Enchantment Types (Nimbus Core Integration)
**Given:** Retail Location "Portal Shop - Elven Realm" in City governed by Elven Kingdom
**And:** Elven Kingdom has cultural rule: "Necromantic enchantments = Prohibited"
**And:** Item "Necromantic Ward" has enchantment classification = "Necromantic"
**When:** User attempts to add "Necromantic Ward" to Elven Realm shop inventory
**Then:** System blocks inventory transfer with error "Necromantic enchantments are prohibited in Elven Kingdom"
**And:** System suggests: "Review Cultural Commerce Rules or select different retail location"

### Scenario 9: Multi-Hero ApplicationArea Filtering (Delyra Workshop Focus)
**Given:** User is assigned Profile = "Delyra Workshop Manager"
**And:** User opens Item Card for "Enchanted Sword"
**Then:** "Production & Enchantment" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Workshop')
**And:** FastTab shows: Enchantment classification, quality requirements, BOM reference, retail display data
**And:** Caravan-specific preservation fields collapsed/hidden (ApplicationArea = 'Nubimancy-Logistics')

**Given:** User opens Location Card for "Enchantment Workshop - Main"
**Then:** "Workshop Configuration" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Workshop')
**And:** FastTab shows: Workshop type, work center assignments, quality checkpoint standards, lunar cycle optimization flags

### Scenario 10: Work Center Maintenance Scheduling Impact
**Given:** Work Center "Enchantment Station 2" has scheduled maintenance on 2025-06-18 (8 hours downtime)
**And:** Production order "ENCH-006" scheduled on 2025-06-18 at this work center
**When:** WorkCenterScheduler evaluates schedule
**Then:** System displays warning "Enchantment Station 2 unavailable 2025-06-18 (scheduled maintenance)"
**And:** System suggests alternative work centers: "Enchantment Station 1 (4 hours available), Enchantment Station 3 (8 hours available)"
**And:** User can reassign to alternative work center or reschedule production

## Integration Points

### Depends On
- Nimbus Core: City registry for retail locations, guild coordination for workshop staff, cultural rules for location-specific retail

### Consumed By
- Delyra's PTEs: Work centers, enchantment refresh, portal shops all extend Manufacturing
