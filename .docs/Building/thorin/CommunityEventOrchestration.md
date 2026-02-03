# Thorin's Community Event Orchestration - Extension Feature Spec

- **Object Range:** 64,000-64,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Supply, Arcane Scroll Processing PTE (shared with Bran)
- **Purpose:** Multi-modal logistics optimization, cross-hero logistics collaboration with Bran, and event supply management

## Features

### Multi-Modal Route Optimization
- Combined sea, land, and portal route planning for optimal delivery
- Mode selection logic: cost, speed, preservation requirements, destination access
- Weather and seasonal route adaptation with mode switching
- Route cost comparison across modes
- Backup route planning: pre-computed alternatives when primary mode fails

### Cross-Hero Logistics Collaboration
- Shared convoy planning with Bran's Caravans (barrels on caravan wagons)
- Shared warehouse utilization tracking and cost allocation
- Joint route intelligence: Bran's threat data + Thorin's delivery schedules
- Coordinated scheduling: align deliveries with caravan routes for efficiency
- Cross-guild coordination: Alebound Couriers and Caravan Captains on shared routes
- Cost sharing and billing: fair allocation of shared logistics costs

### Event Supply Management
- Event supply contract management: volume, timing, ale selection, delivery requirements
- Event-specific logistics planning: staging, setup, on-site management
- Rini's Pinnacle League integration as primary event client
- Festival and celebration supply aligned with city cultural calendars
- Post-event accounting: actual vs. contracted, returns, breakage
- Event profitability analysis

## Objects

### Tables
- MultiModalRoutePlan - Combined route with transport mode per segment
- TransportMode - Transport modes with cost, speed, capacity, limitations
- SharedConvoySchedule - Coordinated delivery planning with Bran's Caravans
- SharedLogisticsCostAllocation - Cost sharing records between heroes
- EventSupplyContract - Event-specific supply agreements
- EventSupplyDelivery - Actual deliveries against event contracts
- CrossGuildAssignment - Alebound Courier + Caravan Captain shared routes

### Enums
- TransportModeType - Land, Sea, Portal, River, Mixed
- ConvoyStatus - Proposed, Confirmed, InTransit, Completed, Cancelled
- EventSupplyStatus - Contracted, Planned, Staged, Delivered, Settled

### Table Extensions
- TransferHeaderExt (Nimbus Supply) - Add multi-modal route reference, shared convoy reference
- ShippingAgentExt (Nimbus Supply) - Add transport mode classification, preservation capability
- SalesHeaderExt - Add event supply contract reference
- LocationExt (Nimbus Supply) - Add transport mode access (port, portal, road)

### Pages
- MultiModalRoutePlanner (Page) - Design routes combining sea, land, portal segments
- SharedConvoyCoordinator (Page) - Plan and track joint logistics with Bran
- EventSupplyManagement (Page) - Event contracts, delivery planning, execution
- EventSupplyList (List) - Browse event supply contracts
- CrossHeroLogisticsDashboard (Page) - Shared routes, warehouse utilization, cost allocation
- TransportModeSetup (List) - Configure transport modes with capabilities and costs

### Codeunits
- MultiModalRouteOptimizer - Find optimal mode combination for delivery requirements
- SharedLogisticsCostAllocator - Calculate fair cost distribution between heroes
- EventSupplyPlanner - Generate delivery schedule from event contract requirements
- ConvoyCoordinationEngine - Align Port & Pour deliveries with Caravan routes

## Implementation Sequence

This PTE extends Nimbus Core, Nimbus Supply, and the shared Arcane Scroll Processing PTE. Build after those foundations and Ale Quality Tracking + Tavern Network are complete.

### Build Order
1. **Phase 1 - Multi-Modal Route Foundation**
   - Enum definitions (TransportModeType, ConvoyStatus, EventSupplyStatus)
   - TransportMode table with cost, speed, capacity, limitations
   - MultiModalRoutePlan table with transport mode per segment
   - TransferHeader extension for multi-modal route reference
   - ShippingAgent extension for transport mode classification, preservation capability
   - Location extension for transport mode access (port, portal, road)

2. **Phase 2 - Multi-Modal Route Optimization**
   - MultiModalRouteOptimizer codeunit
   - Integration with Arcane Scroll Processing PTE for climate data and preservation tracking
   - Integration with Ale Quality Tracking PTE for preservation requirements per ale type
   - MultiModalRoutePlanner page for designing and visualizing routes
   - TransportModeSetup page for configuring transport modes

3. **Phase 3 - Cross-Hero Logistics Collaboration**
   - SharedConvoySchedule table for coordinated delivery planning with Bran's Caravans
   - SharedLogisticsCostAllocation table for cost sharing records
   - CrossGuildAssignment table for Alebound Courier + Caravan Captain shared routes
   - ConvoyCoordinationEngine codeunit
   - SharedLogisticsCostAllocator codeunit
   - SharedConvoyCoordinator page for planning and tracking joint logistics
   - CrossHeroLogisticsDashboard page for shared routes, warehouse utilization, cost allocation

4. **Phase 4 - Event Supply Management**
   - EventSupplyContract, EventSupplyDelivery tables
   - SalesHeader extension for event supply contract reference
   - EventSupplyPlanner codeunit
   - EventSupplyManagement, EventSupplyList pages

5. **Phase 5 - Event Integration**
   - Integration with Rini's Broadcasting PTE for Pinnacle League tournament supply
   - Integration with Tavern Network PTE for event promotion and tavern-based event logistics
   - Integration with Nimbus Core Cultural Calendar for festival supply planning
   - Post-event accounting and profitability analysis

6. **Phase 6 - Cross-PTE Route Intelligence**
   - Integration with Bran's Mystical Route Planning for shared route infrastructure
   - Integration with Bran's threat data for route safety assessment
   - Coordinated scheduling with caravan routes for efficiency

### Dependencies Before Starting
- Nimbus Core Phase 1 complete (City Registry for hub/destination data)
- Nimbus Core Phase 3 complete (Cultural Calendar for festival timing)
- Nimbus Supply Phase 1 complete (Transfer orders, shipping, warehouse management)
- Arcane Scroll Processing PTE Phase 1 complete (Climate data, preservation tracking)
- Ale Quality Tracking PTE Phase 2 complete (Preservation monitoring for route decisions)
- Tavern Network PTE Phase 1 complete (Tavern profiles for event promotion)

### Enables These Features
- Rini's Broadcasting PTE tournament supply coordination (Pinnacle League events)
- Cross-hero logistics optimization with Bran's Caravan Management

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 64,000-64,799
- [ ] TransferHeader extended for multi-modal route reference, shared convoy reference
- [ ] ShippingAgent extended for transport mode classification, preservation capability
- [ ] SalesHeader extended for event supply contract reference
- [ ] Location extended for transport mode access (port, portal, road)
- [ ] Table relations: MultiModalRoutePlan → TransferHeader, SharedConvoySchedule → TransferHeader + Bran's CaravanSchedule, EventSupplyContract → Customer + Event

### Business Logic Quality
- [ ] MultiModalRouteOptimizer selects modes based on: cost, speed, preservation requirements, destination access
- [ ] Mode selection logic accounts for ale type preservation needs (from Ale Quality PTE)
- [ ] Weather and seasonal route adaptation triggers mode switching when primary route unsafe
- [ ] Backup route planning pre-computes alternatives when primary mode fails
- [ ] SharedLogisticsCostAllocator calculates fair cost distribution: weight, volume, distance, mode-specific costs
- [ ] ConvoyCoordinationEngine aligns Port & Pour deliveries with Bran's Caravan routes for efficiency
- [ ] EventSupplyPlanner generates delivery schedule from event contract: volume, timing, ale selection, staging requirements

### Integration Quality
- [ ] Uses Nimbus Core City Registry for hub and destination data, cultural calendars for festival timing
- [ ] Uses Nimbus Supply Transfer orders, shipping, warehouse management
- [ ] Uses Arcane Scroll Processing PTE climate data and preservation tracking for route decisions
- [ ] Uses Ale Quality Tracking PTE preservation data to drive route selection, barrel lifecycle affects logistics
- [ ] Uses Tavern Network PTE to promote events through tavern network, tavern data helps plan event ale selection
- [ ] Integrates with Bran's Mystical Route Planning for shared route infrastructure and threat intelligence
- [ ] Integrates with Rini's Broadcasting PTE for tournament event supply coordination

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Distribution' for Thorin-specific features
- [ ] MultiModalRoutePlanner visualizes route segments with mode per segment (sea → land → portal)
- [ ] SharedConvoyCoordinator shows joint logistics with Bran: shared routes, cost allocation, delivery status
- [ ] EventSupplyManagement displays event contracts with delivery planning timeline and execution tracking
- [ ] CrossHeroLogisticsDashboard shows shared warehouse utilization and cost allocation across heroes
- [ ] TransferOrder has "Multi-Modal Route" FastTab with mode per segment, preservation requirements, backup routes

### Code Quality
- [ ] Transport mode selection logic documented with decision criteria (cost vs. speed vs. preservation)
- [ ] Cost allocation formulas documented: weight-based, volume-based, distance-based, mode-specific adjustments
- [ ] Convoy coordination rules documented: minimum shared route length, safety requirements, scheduling alignment
- [ ] Event supply staging timelines defined as constants (tournament: 3 days pre-event, festival: 7 days)
- [ ] Error messages reference specific logistics issues ("Route to 'Silverpeak' unavailable: portal closed due to storm, switching to land + sea mode")

### Testing Readiness
- [ ] Test scenarios for multi-modal route optimization by preservation requirements
- [ ] Test scenarios for shared convoy cost allocation between Thorin and Bran
- [ ] Test scenarios for event supply planning from contract through delivery
- [ ] Sample data: 10+ transport modes, 20+ multi-modal routes, 5+ shared convoys, 10+ event supply contracts

## Integration Dependency Visualization

```
Thorin's Community Event Orchestration (64,000-64,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Hub and destination data, transport mode access per city
│   ├── Cultural Calendar → Used for: Festival supply planning aligned with city celebrations
│   └── Climate Hierarchy → Inherited through Arcane Scroll Processing for route safety
│
├── Depends On: Nimbus Supply (81,000-81,799)
│   ├── Transfer Orders → Extended for: Multi-modal route reference, shared convoy reference
│   ├── Shipping Management → Extended for: Transport mode classification, preservation capability
│   ├── Warehouse Management → Used for: Shared warehouse utilization tracking and cost allocation
│   └── Location Management → Extended for: Transport mode access (port, portal, road)
│
├── Depends On: Arcane Scroll Processing PTE (52,000-52,799) - Shared with Bran
│   ├── Climate Data → Used for: Weather-based route adaptation and mode switching
│   └── Preservation Tracking → Used for: Route decisions based on preservation requirements
│
├── Depends On: Dwarven Ale Quality Tracking PTE (62,000-62,799)
│   ├── Preservation Data → Used for: Route selection driven by preservation requirements per ale type
│   └── Barrel Lifecycle → Used for: Logistics planning affected by barrel re-enchantment schedules
│
├── Depends On: Tavern Network Relationship Management PTE (63,000-63,799)
│   ├── Tavern Profiles → Used for: Event promotion through tavern network
│   └── Tavern Data → Used for: Planning event ale selection based on tavern clientele
│
├── Extends BC Native Tables
│   ├── TransferHeader → Multi-modal route reference, shared convoy reference
│   ├── ShippingAgent → Transport mode classification, preservation capability
│   ├── SalesHeader → Event supply contract reference for traceability
│   └── Location → Transport mode access (port, portal, road)
│
├── Cross-Hero Collaboration: Bran's Mystical Route Planning (54,000-54,799)
│   ├── Shared Route Infrastructure → Used for: Joint route intelligence and optimization
│   ├── Threat Data → Used for: Route safety assessment (Bran's threat data + Thorin's delivery schedules)
│   └── Caravan Schedules → Used for: Coordinated scheduling to align deliveries with caravan routes
│
├── Consumed By: Rini's Broadcasting PTE (71,000-71,799)
│   └── Tournament event supply coordination for Pinnacle League events
│
└── Cross-Guild Coordination
    └── CrossGuildAssignment for Alebound Couriers + Caravan Captains on shared routes
```

## Test Scenarios

### Scenario 1: Multi-Modal Route Optimization by Preservation Requirements
**Given:** Transfer order to deliver "Hoppy Pale Ale" (fast degradation, requires high preservation) from Hub A to Island City "Coral Bay"
**And:** Ale Quality PTE shows: preservation requirement = minimum 80% effectiveness throughout journey
**And:** Available transport modes: Land (slow, high preservation), Sea (fast, medium preservation), Portal (instant, low preservation due to magical interference)
**And:** MultiModalRouteOptimizer calculates: Land + Sea = 5 days total, 85% preservation maintained
**And:** Portal direct = 1 day, but preservation drops to 65% (below threshold)
**When:** User requests optimal route for Hoppy Pale Ale delivery
**Then:** System recommends: Land (Hub A → Port City, 2 days) + Sea (Port City → Coral Bay, 3 days)
**And:** Route visualization shows: preservation forecast = 85% at delivery (meets requirement)
**And:** Cost comparison displayed: Land + Sea = 100 gold, Portal = 80 gold (but fails preservation requirement)

**Given:** Same destination, but ale type = "Ice Ale" (slow degradation, lower preservation requirement = 60%)
**Then:** System recommends: Portal direct (1 day, 65% preservation) as optimal (faster + cheaper, meets requirement)

### Scenario 2: Weather-Based Mode Switching with Backup Routes
**Given:** Planned route: Sea mode from Port City A → Island B (3 days, 100 gold)
**And:** Event supply contract requires delivery in 5 days for tournament
**And:** Backup route pre-computed: Land + River mode (Port City A → Inland Hub → River Port → Island B, 4 days, 120 gold)
**When:** Weather system indicates: storm approaching sea route (unsafe for next 4 days)
**Then:** System triggers mode switching: automatically activates backup Land + River route
**And:** Notification sent to event planner: "Route switched to backup due to storm, delivery still on schedule (4 days), +20 gold cost"
**And:** ConvoyCoordinationEngine checks: Bran's Caravan traveling same Inland Hub route (opportunity for shared convoy)

### Scenario 3: Shared Convoy Cost Allocation Between Thorin and Bran
**Given:** Thorin's Port & Pour delivery to remote "Mountain Fortress" (50 barrels, weight = 5000 lbs)
**And:** Bran's Caravan delivery to same destination (100 scroll crates, weight = 2000 lbs)
**And:** Both deliveries scheduled for next week
**And:** Individual delivery cost: Thorin = 200 gold, Bran = 150 gold, Total = 350 gold
**And:** Shared convoy cost: 250 gold (efficiency from combined security, single trip)
**When:** SharedLogisticsCostAllocator calculates fair cost distribution
**Then:** Cost allocation based on weight: Thorin 71% (5000/7000 lbs), Bran 29% (2000/7000 lbs)
**And:** Thorin pays: 178 gold (saves 22 gold vs. individual), Bran pays: 72 gold (saves 78 gold)
**And:** SharedLogisticsCostAllocation record created for billing reconciliation
**And:** CrossGuildAssignment created: Alebound Courier "Thora" + Caravan Captain "Roderic" on shared route

**Given:** Shared convoy completes successfully
**Then:** Both heroes' logistics dashboards show: shared convoy success, cost savings, delivery on-time

### Scenario 4: Event Supply Planning from Contract Through Delivery
**Given:** Rini's Broadcasting requests tournament event supply for "Pinnacle League Finals" in City "Silverpeak"
**And:** Event contract: 100 barrels total, 3 ale types (50 Premium Ale, 30 Standard Ale, 20 Limited Edition Seasonal)
**And:** Event date: 10 days from now, staging required: 3 days pre-event (tournament standard)
**And:** Tavern Network PTE identifies: 8 taverns in Silverpeak (3 Premium tier, 5 Curated tier)
**When:** EventSupplyPlanner generates delivery schedule
**Then:** Delivery plan created:
  - Day 1-5: Source barrels from hubs (check inventory, allocate barrels)
  - Day 6: Transport to Silverpeak staging location (multi-modal route: Hub A → Silverpeak via land)
  - Day 7-9: Staging at Premium tier tavern "The Champion's Rest" (storage + quality verification)
  - Day 10: Event day delivery to tournament venue
**And:** EventSupplyManagement page shows timeline with checkpoints and status tracking
**And:** Premium tier taverns offered exclusive ale package, Curated tier offered standard supply

**Given:** Event completes
**Then:** Post-event accounting reconciles: contracted 100 barrels, delivered 100, returned 5 empty, breakage 2
**And:** Event profitability analysis: revenue vs. costs (transport, staging, breakage)

### Scenario 5: Coordinated Scheduling with Bran's Caravan Routes
**Given:** Bran's Caravan Captain "Roderic" travels route: Hub A → City B → City C weekly (every Oathday)
**And:** Thorin has delivery to City C scheduled for next week (flexible timing)
**And:** Thorin's delivery: 30 barrels, requires safe route (remote location, bandit risk)
**When:** ConvoyCoordinationEngine identifies shared route opportunity
**Then:** System suggests: "Schedule Thorin's delivery on Oathday to align with Roderic's caravan (safer, cost-efficient)"
**And:** SharedConvoySchedule created with status = Proposed
**And:** Notification sent to both Caskwarden (Thorin) and Caravan Captain (Bran) for confirmation
**And:** Upon confirmation, status = Confirmed, deliveries synchronized

**Given:** Shared convoy encounters threat on route (Bran's threat detection)
**Then:** Both heroes' threat intelligence updated, convoy re-routes using backup path
**And:** CrossGuildAssignment tracks shared threat response, improves future route planning

### Scenario 6: Rini's Tournament Event Supply Coordination
**Given:** Rini schedules Pinnacle League tournament in "Silverpeak" with 500 expected attendees
**And:** Event contract: 150 barrels (high volume), ale selection: crowd-pleasing varieties (Premium Ale, Golden Ale, Fire-Brewed Ale)
**And:** Tavern Network PTE: 3 Premium tier taverns in Silverpeak with event promotion capability
**When:** EventSupplyPlanner coordinates with Tavern Network and Rini's Broadcasting
**Then:** Event supply plan integrates with tavern promotion:
  - Premium taverns promote tournament through clientele (advance ticket sales, ale previews)
  - Event staging at "The Champion's Rest" (Premium tavern with largest capacity)
  - Ale selection optimized for tournament demographic (uses Tavern Network clientele analysis)
  - Post-event feedback from taverns informs future tournament supply planning
**And:** EventSupplyManagement page links to Rini's Broadcasting tournament schedule
**And:** Delivery timeline synchronized with tournament setup and teardown schedule

### Scenario 7: Festival Supply Aligned with Cultural Calendar
**Given:** Nimbus Core Cultural Calendar shows: "Harvest Festival" in City "Goldleaf" in 15 days (7-day celebration)
**And:** Festival tradition: heavy ale consumption, prefer seasonal and traditional ales
**And:** Tavern Network PTE: 12 taverns in Goldleaf (various tiers)
**When:** EventSupplyPlanner generates festival supply plan
**Then:** Supply plan based on cultural context:
  - Ale selection: Seasonal Harvest Ale (from Ale Quality PTE seasonal tracking), Traditional Stout, Herbal Ale
  - Volume calculation: 200 barrels total (based on city population + festival attendance)
  - Staging timeline: 7 days pre-festival (festival standard, longer than tournament)
  - Multi-modal route: Hub B → Goldleaf via land (harvest season = good weather, land route optimal)
**And:** Tavern distribution: Premium tier taverns receive exclusive Seasonal Harvest Ale, Curated/Basic receive Traditional Stout
**And:** Post-festival accounting: actual consumption vs. planned, profitability by ale type

### Scenario 8: ApplicationArea UI Filtering for Multi-Modal Route
**Given:** User is assigned Profile = "Thorin Distribution Manager"
**And:** User opens Transfer Order for delivery to Island City "Coral Bay"
**Then:** "Multi-Modal Route" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Distribution')
**And:** FastTab shows:
  - Route segments: Land (Hub A → Port City, 2 days) + Sea (Port City → Coral Bay, 3 days)
  - Preservation forecast: 85% at delivery (meets requirement for ale type)
  - Backup routes: Portal direct (1 day, 65% preservation), Land + River (4 days, 90% preservation)
  - Cost comparison: Land + Sea = 100 gold, Portal = 80 gold, Land + River = 120 gold
  - Shared convoy opportunities: Bran's Caravan traveling to Port City (potential 15% cost savings)
**And:** Route visualization map displayed with segment breakdown

**Given:** User is assigned Profile = "Basic Warehouse User" (standard BC profile, no Nubimancy distribution)
**Then:** "Multi-Modal Route" FastTab is NOT visible (ApplicationArea filtering)
**And:** Transfer Order shows standard BC fields only

### Scenario 9: Shared Warehouse Utilization Tracking
**Given:** Hub A warehouse: total capacity = 500 barrels
**And:** Thorin's inventory: 300 barrels (60% utilization)
**And:** Bran requests shared warehouse space for 50 scroll crates (equivalent to 100 barrel capacity)
**When:** SharedLogisticsCostAllocator calculates warehouse cost allocation
**Then:** Warehouse utilization: Thorin 60%, Bran 20%, Available 20%
**And:** Cost allocation: Thorin pays 75% of warehouse rent (300/400 used), Bran pays 25% (100/400 used)
**And:** CrossHeroLogisticsDashboard shows shared warehouse utilization across all hubs
**And:** Alert triggered if utilization exceeds 85%: "Hub A warehouse approaching capacity, consider expansion or reallocate inventory"

### Scenario 10: Preservation Data Drives Route Selection (Cross-PTE Integration)
**Given:** Barrel #1001 contains "Alchemical Elixir Ale" (requires Lunar Stabilization preservation, minimum 90% effectiveness)
**And:** Ale Quality Tracking PTE shows: barrel preservation effectiveness = 92% (Good)
**And:** Planned route: Land + Sea to Island (5 days, preservation forecast = 88% at delivery, BELOW 90% requirement)
**When:** MultiModalRouteOptimizer evaluates route options
**Then:** System rejects Land + Sea route (fails preservation requirement)
**And:** System recommends: Portal direct (1 day, preservation drops only to 90%, MEETS requirement due to speed)
**And:** Cost comparison: Portal = 120 gold (premium for preservation-sensitive ale), Land + Sea = 100 gold (rejected)
**And:** Notification to Caskwarden: "Alchemical Elixir Ale requires Portal delivery to maintain Lunar Stabilization preservation"

## Integration Points

### Depends On
- Nimbus Core: City registry for hub and destination data, cultural calendars
- Nimbus Supply: Transfer orders, shipping, warehouse management
- Arcane Scroll Processing PTE: Climate data, preservation tracking for route decisions

### Cross-PTE
- Ale Quality Tracking: Preservation data drives route selection, barrel lifecycle affects logistics
- Tavern Network: Network promotes events, tavern data helps plan event ale selection, hubs stage events
- Bran's Mystical Route Planning: Shared route infrastructure and intelligence
- Rini's Broadcasting: Tournament event supply coordination
