# Nimbus Supply - Extension Feature Spec

- **Object Range:** 81,000-81,799
- **Dependencies:** Nimbus Core Foundation
- **Purpose:** Advanced multi-location supply chain and logistics management for Bran and Thorin's businesses

## Features

### Multi-Location Inventory Management
- Location-based inventory tracking across warehouses, hubs, meetup points
- Location types: Distribution Center, Regional Hub, Meetup Point, Shared Facility, In-Transit
- **Climate zone hierarchy:** Inherits from City → Realm, with optional location-specific override (e.g., climate-controlled warehouse)
- Location capacity management
- Cross-location inventory visibility

### Route Planning & Optimization
- Route definitions between locations
- Route difficulty classification (Green/Yellow/Orange/Red)
- Distance and estimated transit time per route
- Route segment definitions for multi-leg journeys
- Seasonal route availability

### Warehouse Management
- Warehouse workflow management
- Storage zone definitions
- Receiving and put-away processes
- Pick and ship processes
- Shared warehouse cost allocation (Bran-Thorin shared facilities)

### Shipping & Logistics
- Shipping agent management with service types
- Multi-modal transport coordination (land, sea, portal)
- Shipment tracking foundation
- Delivery scheduling and confirmation
- Shipping cost calculation with route difficulty multipliers

### Transfer Order Management
- Transfer orders between locations
- Multi-location transfer routing
- In-transit tracking
- Transfer order approval workflows

### Purchase & Sales Order Processing
- Standard purchase order workflows
- Sales order processing with location-aware fulfillment
- Order-to-delivery tracking
- Multi-currency support for cross-realm transactions

## Objects

### Tables
- SupplySetup - Supply module configuration
- RouteHeader - Route definitions between locations
- RouteSegment - Individual legs of a route
- RouteDifficulty - Difficulty classification reference data
- ShipmentHeader - Shipment master records
- ShipmentLine - Shipment line items
- ShipmentTrackingEntry - Tracking events for shipments
- WarehouseZone - Storage zone definitions
- LocationType - Location type classifications

### Enums
- RouteDifficultyLevel - Green, Yellow, Orange, Red
- LocationType - DistributionCenter, RegionalHub, MeetupPoint, SharedFacility, InTransit
- TransportMode - Land, Sea, Portal
- ShipmentStatus - Planned, InTransit, Delivered, Delayed, Failed

### Table Extensions
- Location (BC 14) - Add City Code (links to City table), climate zone override (inherits from City→Realm if blank), location type, capacity, geographic challenge reference
- ShippingAgent (BC 291) - Add transport mode, route difficulty capability
- TransferHeader (BC 5740) - Add route reference, estimated delivery, difficulty rating
- SalesHeader (BC 36) - Add fulfillment location, shipping priority

### Pages
- SupplySetup (Card) - Module configuration
- RouteList (List) - Browse routes
- RouteCard (Card) - Route detail with segments
- ShipmentList (List) - Browse shipments
- ShipmentCard (Card) - Shipment detail with tracking
- ShipmentTrackingEntries (ListPart) - Tracking history
- WarehouseZoneList (List) - Zone management
- RouteSegmentList (ListPart) - Segments within a route

### Codeunits
- RouteCalculationEngine - Calculate optimal routes between locations
- ShipmentTrackingManager - Create and update tracking events
- TransferOrderManager - Enhanced transfer order processing
- ShippingCostCalculator - Calculate costs with difficulty multipliers
- WarehouseWorkflowManager - Warehouse operation logic

## Implementation Sequence

This extension builds on Nimbus Core Foundation and must be built after City Registry and Cultural Commerce systems are complete.

### Build Order
1. **Phase 1 - Core Supply Data Model**
   - SupplySetup table and configuration page
   - Enum definitions (RouteDifficultyLevel, LocationType, TransportMode, ShipmentStatus)
   - Location extension with City Code, climate zone override, location type
   - RouteDifficulty reference table

2. **Phase 2 - Route Planning System**
   - RouteHeader, RouteSegment tables
   - RouteCalculationEngine codeunit
   - RouteList, RouteCard, RouteSegmentList pages
   - Integration with Nimbus Core City registry for route endpoints

3. **Phase 3 - Shipping & Logistics**
   - ShippingAgent extension with transport mode and difficulty capability
   - ShipmentHeader, ShipmentLine, ShipmentTrackingEntry tables
   - ShippingCostCalculator, ShipmentTrackingManager codeunits
   - ShipmentList, ShipmentCard, ShipmentTrackingEntries pages

4. **Phase 4 - Warehouse Management**
   - WarehouseZone table
   - WarehouseWorkflowManager codeunit
   - WarehouseZoneList page
   - Shared warehouse cost allocation logic

5. **Phase 5 - Transfer & Order Processing**
   - TransferHeader extension with route reference, estimated delivery
   - SalesHeader extension with fulfillment location, shipping priority
   - TransferOrderManager codeunit
   - Integration with BC native transfer order and sales order workflows

6. **Phase 6 - Multi-Hero Integration Points**
   - ApplicationArea = 'Nubimancy-Logistics, Nubimancy-Distribution' for shared features
   - Profile configurations for Bran (logistics focus) vs Thorin (distribution focus)
   - FastTab organization on Location Card, Sales Order, Transfer Order

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Climate Hierarchy)
- Nimbus Core Cultural Commerce Rules (for route validation)

### Blocks These Extensions
- Bran's Mystical Route Planning PTE (requires Route Planning System, Phase 2)
- Thorin's Ale Quality Tracking PTE (requires Multi-Location Inventory, Phase 1)
- Thorin's Tavern Network PTE (requires Shipping & Logistics, Phase 3)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 81,000-81,799
- [ ] Location extension properly inherits climate from City→Realm with optional override
- [ ] RouteHeader has proper validation for origin/destination location codes
- [ ] ShipmentHeader/Line follow BC document pattern (Header/Line relationship)
- [ ] All enum values clearly named (avoid abbreviations)
- [ ] Table relations defined: RouteSegment → RouteHeader, ShipmentLine → ShipmentHeader

### Business Logic Quality
- [ ] RouteCalculationEngine considers route difficulty in cost calculations
- [ ] Climate zone defaults correctly from City to Location (uses Core Foundation hierarchy)
- [ ] ShippingCostCalculator applies difficulty multipliers correctly (Green 1.0x, Yellow 1.3x, Orange 1.6x, Red 2.0x)
- [ ] Route validation checks cultural commerce rules from Core Foundation
- [ ] Multi-modal transport coordination handles mode transitions (Land→Portal, Sea→Land)

### Integration Quality
- [ ] Location extension uses City Code from Core Foundation (not duplicate city field)
- [ ] Route validation calls CulturalRuleEngine from Core Foundation
- [ ] Transfer order processing integrates with BC native TransferHeader (5740)
- [ ] Sales order processing extends BC native SalesHeader (36)
- [ ] Warehouse zones use BC Location (14) as foundation, not custom location table

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Logistics, Nubimancy-Distribution' for shared features
- [ ] Bran profile emphasizes route planning, caravan management
- [ ] Thorin profile emphasizes distribution hubs, warehouse operations
- [ ] Location Card has "Supply Chain" FastTab with climate zone, route access, capacity
- [ ] Route Card shows multi-leg journey visualization with segments as ListPart
- [ ] Shipment Card has tracking history as ListPart (ShipmentTrackingEntries)

### Code Quality
- [ ] RouteCalculationEngine handles multi-leg journeys (segment sequencing)
- [ ] Distance and time calculations documented with units (km, hours)
- [ ] Seasonal route availability logic considers lunar cycle data from Core Foundation
- [ ] Error messages reference specific route difficulty issues ("Route STORM→FROST rated Red, requires experienced captain")

### Testing Readiness
- [ ] Test scenarios for route calculation with difficulty multipliers
- [ ] Test scenarios for climate zone inheritance (Location→City→Realm)
- [ ] Test scenarios for multi-leg route sequencing
- [ ] Sample data: 10+ cities, 20+ routes, 5+ locations per hero

## Integration Dependency Visualization

```
Nimbus Supply (81,000-81,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Route endpoints, location metadata, climate zones
│   ├── Climate Hierarchy → Used for: Location climate defaulting (Realm→City→Location)
│   ├── Cultural Commerce Rules → Used for: Route validation, trade restrictions
│   └── Guild System → Used for: Courier coordination, shared staff between heroes
│
├── Extends BC Native Tables
│   ├── Location (BC 14) → Add: City Code, climate override, location type, capacity
│   ├── ShippingAgent (BC 291) → Add: Transport mode, difficulty capability
│   ├── TransferHeader (BC 5740) → Add: Route reference, estimated delivery, difficulty rating
│   └── SalesHeader (BC 36) → Add: Fulfillment location, shipping priority
│
└── Consumed By: Hero PTEs
    ├── Bran's Mystical Route Planning (50,000-50,799)
    │   └── Uses: RouteHeader/Segment for inter-realm caravan routes with lunar danger adjustments
    ├── Bran's Caravan Fleet Management (51,000-51,799)
    │   └── Uses: ShipmentTracking for caravan location, route assignment for fleet dispatch
    ├── Bran's Arcane Scroll Processing (52,000-52,799)
    │   └── Uses: Multi-location inventory for scroll ingredient sourcing across hubs
    ├── Thorin's Ale Quality Tracking (62,000-62,799)
    │   └── Uses: Multi-location inventory for barrel tracking, Location climate for degradation
    ├── Thorin's Tavern Network (63,000-63,799)
    │   └── Uses: ShippingAgent/Shipment for Alebound Courier deliveries to taverns
    ├── Thorin's Community Event Orchestration (64,000-64,799)
    │   └── Uses: Route planning for event supply logistics, transfer orders for hub-to-event shipments
    └── Enhanced Inventory PTE (shared Bran/Thorin)
        └── Uses: Location extensions for magical preservation by climate zone
```

## Test Scenarios

### Scenario 1: Climate Zone Inheritance for Location
**Given:** Realm "Desert Kingdom" has base climate = Arid
**And:** City "Oasis Haven" in Desert Kingdom has local climate override = Subtropical
**And:** Location "Distribution Hub A" in Oasis Haven has no facility climate override
**When:** User queries climate zone for Hub A
**Then:** System returns Subtropical (inherited from City override)

**Given:** Same setup, Location "Climate-Controlled Warehouse" has facility override = Temperate
**When:** User queries climate zone for this warehouse
**Then:** System returns Temperate (facility override takes precedence)

### Scenario 2: Route Difficulty Cost Multiplier
**Given:** Route "Stormhaven to Frosthaven" has difficulty = Red
**And:** Base shipping cost = 100 gold
**When:** ShippingCostCalculator calculates route cost
**Then:** Final cost = 200 gold (Red difficulty = 2.0x multiplier)

**Given:** Route "Capital to Port City" has difficulty = Green
**And:** Base shipping cost = 100 gold
**Then:** Final cost = 100 gold (Green difficulty = 1.0x multiplier, no increase)

### Scenario 3: Multi-Leg Route Sequencing
**Given:** Origin = "Stormhaven", Destination = "Frosthaven"
**And:** No direct route exists between these cities
**And:** RouteSegment 1: Stormhaven → Midpoint Hub (100 km, 5 hours, Yellow difficulty)
**And:** RouteSegment 2: Midpoint Hub → Frosthaven (150 km, 8 hours, Red difficulty)
**When:** RouteCalculationEngine calculates optimal route
**Then:** System returns 2-segment route with total distance = 250 km, total time = 13 hours
**And:** Overall difficulty = Red (highest difficulty across segments)
**And:** Cost multiplier = weighted average of segments or max difficulty (design decision)

### Scenario 4: Seasonal Route Availability with Lunar Cycle
**Given:** Route "Mountain Pass" has seasonal availability = "Safe except during dual dark moon"
**And:** Current lunar cycle shows Silvara and Coprus both approaching new moon (conjunction warning from Core Foundation)
**When:** User plans transfer order using this route
**Then:** System displays warning "Mountain Pass danger level elevated due to dual dark moon conjunction (Feb 10-12, 2025)"
**And:** Route still selectable but flagged with caution

### Scenario 5: Cultural Commerce Route Validation
**Given:** Route "Kingdom A to Kingdom B" crosses realm border
**And:** Kingdom B has trade restriction: Item Category "Weapons" = Prohibited
**And:** Transfer Order includes Item "Steel Sword" (Category = Weapons)
**When:** User attempts to create transfer order on this route
**Then:** System blocks transfer order with error "Weapons are prohibited in Kingdom B (destination realm)"
**And:** System suggests: "Review Trade Restrictions or change destination location"

### Scenario 6: Shared Warehouse Cost Allocation (Bran-Thorin)
**Given:** Location "Shared Hub 1" has WarehouseZone records for both Bran's scrolls and Thorin's ale
**And:** Bran uses 60% of warehouse capacity, Thorin uses 40%
**When:** Monthly warehouse cost allocation runs
**Then:** System calculates cost split: Bran = 60% of rent/utilities, Thorin = 40%
**And:** Costs posted to respective company GL accounts

### Scenario 7: Multi-Modal Transport Coordination
**Given:** Route "Island City to Mainland Port" requires Sea transport
**And:** Route "Mainland Port to Inland City" requires Land transport
**And:** Shipment needs to go from Island City to Inland City
**When:** User creates shipment for this route
**Then:** System creates ShipmentTrackingEntry for Sea leg (ShippingAgent with TransportMode = Sea)
**And:** System creates second ShipmentTrackingEntry for Land leg (ShippingAgent with TransportMode = Land)
**And:** Mainland Port marked as transfer point in tracking

### Scenario 8: Location Type and Capacity Management
**Given:** Location "Regional Hub" has LocationType = RegionalHub, Capacity = 5000 units
**And:** Current inventory at this location = 4900 units
**When:** User attempts transfer order of 200 units to this hub
**Then:** System displays warning "Regional Hub near capacity (4900/5000). Transfer of 200 units will exceed capacity by 100."
**And:** Transfer order requires approval or capacity increase

### Scenario 9: ApplicationArea Multi-Hero UI Filtering
**Given:** User is assigned Profile = "Bran Logistics Coordinator"
**And:** User opens Location Card for "Distribution Hub A"
**Then:** "Supply Chain" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Logistics')
**And:** FastTab shows: Route connections, climate zone, location type, capacity
**And:** Warehouse zones visible but de-emphasized (more relevant to Thorin's operations)

**Given:** User is assigned Profile = "Thorin Distribution Manager"
**And:** User opens same Location Card
**Then:** "Supply Chain" FastTab is visible (ApplicationArea = 'Nubimancy-Distribution')
**And:** FastTab emphasizes: Warehouse zones, shared facility cost allocation, tavern delivery routes
**And:** Caravan route details de-emphasized (more relevant to Bran)

## Integration Points

### Depends On
- Nimbus Core: City registry for location metadata, cultural commerce rules for route validation

### Consumed By
- Bran's PTEs: All 3 PTEs extend Supply routing, inventory, and shipping
- Thorin's PTEs: All 3 PTEs extend Supply inventory, warehouse, and distribution
- Enhanced Inventory PTE (shared Bran/Thorin): Extends inventory with magical preservation
