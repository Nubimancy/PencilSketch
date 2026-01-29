# Delyra's Portal Shop Management - Extension Feature Spec

- **Object Range:** 61,000-61,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Manufacturing
- **Purpose:** Multi-dimensional portal-connected retail with cross-shop inventory sync, portal-based fulfillment, and dimensional gateway operations

## Features

### Cross-Shop Inventory Synchronization
- Real-time inventory visibility across all 5 shop locations
- Cross-location inventory search for customer requests
- Automated rebalancing suggestions based on demand patterns
- Portal transfer orders for moving inventory between shops
- Inventory reservation across locations (reserve at one shop for pickup at another)

### Portal-Based Customer Service
- Customer profile recognized across all locations
- Cross-location order placement: order anywhere, deliver/pickup anywhere
- Portal pickup scheduling
- Portal delivery coordination for commissions and refresh returns
- Multi-location browsing: staff show items from other locations via portal

### Dimensional Gateway Operations
- Portal gateway status monitoring (operational, maintenance, offline)
- Portal mage scheduling for maintenance and transfers
- Gateway capacity tracking (throughput limits)
- Maintenance scheduling to minimize disruption
- Emergency protocols for gateway failure
- Cost tracking for portal operations

### Location-Specific Retail Optimization
- Per-location demand analysis (what sells where)
- Cultural adaptation tracking per city
- Location-specific pricing guidance
- Seasonal demand patterns per location
- Cross-location sales attribution

## Objects

### Tables
- PortalGateway - Gateway profiles with status, capacity, maintenance schedule
- PortalTransferOrder - Inventory movement between shops via portal
- PortalPickupSchedule - Customer pickup appointments
- GatewayMaintenanceLog - Maintenance history and upcoming schedules
- LocationDemandProfile - Per-location sales patterns and seasonal data
- CrossLocationReservation - Inventory reserved at one location for another
- ShopProfile - Retail location configuration with cultural focus

### Enums
- GatewayStatus - Operational, Maintenance, Offline, Emergency
- PortalTransferStatus - Requested, Scheduled, InTransit, Completed, Failed
- PickupStatus - Scheduled, Ready, Collected, Expired

### Table Extensions
- LocationExt (Nimbus Manufacturing) - Add portal gateway reference, cultural adaptation profile
- SalesHeaderExt - Add portal fulfillment method, originating location, fulfillment location
- ItemExt - Add location-specific display/positioning notes
- CustomerExt - Add preferred location, cross-location purchase history

### Pages
- PortalNetworkDashboard (Page) - All gateway statuses, active transfers, capacity
- CrossShopInventoryBrowser (Page) - Search and view inventory across all locations
- PortalTransferManagement (Page) - Create and track inter-shop transfers
- PortalTransferList (List) - Browse transfers
- PortalPickupScheduling (Page) - Manage customer pickup appointments
- GatewayMaintenancePlanner (Page) - Schedule and track portal maintenance
- LocationDemandAnalytics (Page) - Per-location sales analysis and trends
- ShopProfileCard (Card) - Shop detail with cultural focus and demand data

### Codeunits
- PortalTransferProcessor - Execute inventory transfers between locations
- GatewayStatusMonitor - Check gateway health, trigger maintenance alerts
- CrossLocationInventorySearch - Aggregate inventory across connected shops
- LocationDemandAnalyzer - Calculate demand patterns and rebalancing recommendations

## Implementation Sequence

This PTE builds on Nimbus Core Foundation and Nimbus Manufacturing. Can be developed in parallel with other Delyra PTEs but integrates closely with them.

### Build Order
1. **Phase 1 - Portal Gateway Infrastructure**
   - Enum definitions (GatewayStatus, PortalTransferStatus, PickupStatus)
   - PortalGateway, GatewayMaintenanceLog tables
   - Location extension with portal gateway reference
   - GatewayStatusMonitor codeunit
   - PortalNetworkDashboard page

2. **Phase 2 - Cross-Shop Inventory Management**
   - CrossLocationReservation table
   - Location extension with cultural adaptation profile
   - CrossLocationInventorySearch codeunit
   - CrossShopInventoryBrowser page
   - Real-time inventory visibility across all 5 shop locations

3. **Phase 3 - Portal Transfer Operations**
   - PortalTransferOrder table
   - PortalTransferProcessor codeunit
   - PortalTransferManagement, PortalTransferList pages
   - Integration with Nimbus Core City registry for route validation
   - Gateway capacity tracking and scheduling

4. **Phase 4 - Customer Cross-Location Service**
   - PortalPickupSchedule table
   - Customer extension with preferred location, cross-location purchase history
   - SalesHeader extension with portal fulfillment method, originating/fulfillment locations
   - PortalPickupScheduling page
   - Portal delivery coordination

5. **Phase 5 - Location-Specific Optimization**
   - LocationDemandProfile, ShopProfile tables
   - Item extension with location-specific display/positioning notes
   - LocationDemandAnalyzer codeunit
   - LocationDemandAnalytics, ShopProfileCard pages
   - Integration with Nimbus Core Cultural Commerce Rules

6. **Phase 6 - Cross-PTE Integration**
   - Integration with Multi-planar Work Centers for production-to-shop transfers
   - Integration with Enchantment Refresh for cross-shop refresh services
   - Demand data feeding back to work center production planning

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Cultural Commerce Rules)
- Nimbus Manufacturing Phase 1-2 complete (Multi-location inventory, retail sales processing)

### Enables These Features
- Enchantment Refresh Phase 6 (refresh service drop-off/pickup at any shop)
- Multi-planar Work Centers demand-driven production (shop sales data drives workshop production)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 61,000-61,799
- [ ] PortalGateway has status, capacity, maintenance schedule fields
- [ ] PortalTransferOrder follows BC document pattern (header with status tracking)
- [ ] CrossLocationReservation links to Item, Location, and reservation system
- [ ] LocationDemandProfile tracks per-location sales patterns with date ranges
- [ ] Table relations: PortalGateway → Location, PortalTransferOrder → Location (origin/destination)

### Business Logic Quality
- [ ] GatewayStatusMonitor checks gateway health, triggers maintenance alerts
- [ ] PortalTransferProcessor validates gateway operational status before transfer
- [ ] CrossLocationInventorySearch aggregates real-time inventory across all 5 shops
- [ ] LocationDemandAnalyzer calculates demand patterns and rebalancing recommendations
- [ ] Portal pickup scheduling prevents over-scheduling beyond gateway capacity
- [ ] Emergency protocols handle gateway failure scenarios (fall back to physical shipping)

### Integration Quality
- [ ] Uses Nimbus Core City Registry for shop location metadata
- [ ] Uses Nimbus Core Cultural Commerce Rules for location-specific retail adaptation
- [ ] Extends Nimbus Manufacturing Location for portal gateway reference
- [ ] Integrates with Multi-planar Work Centers for finished goods transfers
- [ ] Coordinates with Enchantment Refresh for cross-shop service routing
- [ ] Sales attribution tracks originating location vs fulfillment location

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Workshop' for Delyra-specific features
- [ ] PortalNetworkDashboard shows all 5 gateways with real-time status, active transfers, capacity utilization
- [ ] CrossShopInventoryBrowser allows search across all locations with availability visualization
- [ ] PortalTransferManagement shows transfer timeline with gateway scheduling
- [ ] LocationDemandAnalytics visualizes per-location sales trends with cultural adaptation insights
- [ ] ShopProfileCard shows shop detail with cultural focus, demand patterns, gateway status

### Code Quality
- [ ] Gateway capacity calculations documented (throughput limits per time period)
- [ ] Portal transfer cost formulas defined (base cost + distance multiplier + urgency premium)
- [ ] Demand rebalancing logic considers cultural preferences per location
- [ ] Gateway maintenance scheduling minimizes disruption (off-peak hours)
- [ ] Error messages reference specific gateway issues ("Gateway 'Stormhaven Portal' offline, transfer delayed")

### Testing Readiness
- [ ] Test scenarios for cross-shop inventory search and reservation
- [ ] Test scenarios for portal transfer with gateway capacity constraints
- [ ] Test scenarios for gateway failure and emergency protocols
- [ ] Sample data: 5 shop locations, 5 portal gateways, 100+ items with varying demand patterns

## Integration Dependency Visualization

```
Delyra's Portal Shop Management (61,000-61,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Shop location metadata, cultural context per city
│   ├── Cultural Commerce Rules → Used for: Location-specific retail adaptation, customs
│   └── Guild System → Used for: Portal mage scheduling, staff coordination
│
├── Depends On: Nimbus Manufacturing (83,000-83,799)
│   ├── Multi-Location Inventory → Used for: Cross-shop inventory visibility and reservations
│   ├── Retail Sales Processing → Extended for: Portal fulfillment method, cross-location orders
│   └── Location Management → Extended for: Portal gateway reference, cultural adaptation profile
│
├── Extends BC Native Tables
│   ├── Location (BC 14) → Add: Portal gateway reference, cultural adaptation profile, shop configuration
│   ├── SalesHeader (BC 36) → Add: Portal fulfillment method, originating location, fulfillment location
│   ├── Item (BC 27) → Add: Location-specific display/positioning notes, demand pattern flags
│   └── Customer (BC 18) → Add: Preferred location, cross-location purchase history
│
├── Consumed By: Enchantment Refresh Services (60,000-60,799)
│   └── Cross-shop refresh routing: drop-off at one location, pickup at another
│
├── Consumed By: Multi-planar Work Centers (59,000-59,799)
│   └── Demand data drives production planning, finished goods portal transfer to shops
│
└── Coordinates With: All Delyra PTEs
    └── Unified customer experience across workshop and retail operations
```

## Test Scenarios

### Scenario 1: Cross-Shop Inventory Search for Customer Request
**Given:** Customer at "Stormhaven Branch" requests enchanted item "Frostbrand Sword"
**And:** Stormhaven inventory: 0 units
**And:** Other shop inventories: Harbor District = 2 units, Arcane Quarter = 1 unit, Market Square = 0 units, Temple District = 0 units
**When:** Staff uses CrossShopInventoryBrowser to search "Frostbrand Sword"
**Then:** System displays: "Available at 2 locations: Harbor District (2 units), Arcane Quarter (1 unit)"
**And:** Staff offers customer: "We can portal-transfer from Harbor District, ready for pickup in 2 hours"

**Given:** Customer approves portal transfer from Harbor District
**Then:** PortalTransferOrder created: Origin = Harbor District, Destination = Stormhaven
**And:** CrossLocationReservation locks 1 unit at Harbor District for this customer
**And:** PortalPickupSchedule created for customer pickup in 2 hours

### Scenario 2: Portal Gateway Capacity Constraint Handling
**Given:** Portal Gateway "Stormhaven Portal" has capacity = 10 transfers per hour
**And:** Current hour has 9 active transfers scheduled
**When:** Staff attempts to create 3 additional portal transfers
**Then:** System allows first transfer (reaches capacity of 10)
**And:** System displays warning for transfers 2-3: "Gateway at capacity, next available slot in 1 hour"
**And:** Staff can schedule transfers for next hour or select alternative gateway (if multi-gateway shop)

**Given:** Rush transfer requested for high-priority customer
**Then:** System suggests: "Emergency portal slot available (premium cost 2x), displaces lower-priority transfer"
**And:** Lower-priority transfer automatically rescheduled to next available slot

### Scenario 3: Gateway Failure and Emergency Protocol
**Given:** Portal Gateway "Harbor District Portal" status = Operational
**And:** 5 active PortalTransferOrders scheduled for next 2 hours
**When:** GatewayStatusMonitor detects gateway failure (status changes to Offline)
**Then:** System triggers emergency protocol: "Harbor District Portal offline, initiating fallback"
**And:** All pending transfers automatically rerouted: Option 1 = physical courier delivery (slower), Option 2 = transfer via alternative gateway path (multi-leg)
**And:** Affected customers notified of delay and offered compensation (discount on next purchase)

**Given:** Gateway maintenance required (status = Maintenance)
**Then:** GatewayMaintenancePlanner schedules during off-peak hours (late night)
**And:** No new transfers scheduled during maintenance window
**And:** Portal mage assigned from Guild system for maintenance work

### Scenario 4: Cross-Location Order Placement and Fulfillment
**Given:** Customer in "Market Square" location places order for custom enchanted item
**And:** Item requires workshop production (not in stock at any shop)
**When:** Sales order created with portal fulfillment method = "Workshop Direct"
**Then:** SalesHeader extension records: Originating Location = Market Square, Fulfillment Location = Arcane Quarter (workshop)
**And:** Production order created at Multi-planar Work Centers (workshop)
**And:** Upon completion, PortalTransferOrder created: Workshop → Market Square
**And:** Customer notified: "Your custom order is ready for pickup at Market Square Branch"

**Given:** Customer changes mind, requests pickup at Temple District instead
**Then:** System updates Fulfillment Location = Temple District
**And:** Portal transfer rerouted: Workshop → Temple District (original route cancelled)

### Scenario 5: Location-Specific Demand Analysis and Rebalancing
**Given:** LocationDemandProfile for "Stormhaven Branch" shows high demand for "Ice-based Enchantments"
**And:** LocationDemandProfile for "Market Square" shows low demand for same category
**And:** Current inventory: Stormhaven = 2 units Ice enchantments, Market Square = 10 units
**When:** LocationDemandAnalyzer runs weekly rebalancing check
**Then:** System recommends: "Transfer 5 units Ice enchantments from Market Square → Stormhaven"
**And:** Suggested PortalTransferOrder created with rebalancing reasoning
**And:** Workshop production planner notified: "Increase Ice enchantment production for Stormhaven demand"

**Given:** Cultural adaptation profile for "Temple District" indicates "Healing/Divine enchantments preferred"
**Then:** Item display notes for Temple District emphasize healing properties in sales pitch

### Scenario 6: Portal Pickup Scheduling with Customer Preference
**Given:** Customer "Adventurer Guild Representative" has preferred location = "Harbor District Branch"
**And:** Customer purchase history: 80% of pickups at Harbor District
**When:** Customer places order at "Arcane Quarter" shop
**Then:** System suggests: "Would you like this delivered to your preferred Harbor District location?"
**And:** Customer approves, PortalTransferOrder created: Arcane Quarter → Harbor District
**And:** PortalPickupSchedule created for Harbor District with customer notification

**Given:** Customer declines transfer, wants immediate pickup at Arcane Quarter
**Then:** No portal transfer created, standard pickup at originating location

### Scenario 7: Multi-Leg Portal Transfer for Geographically Separated Shops
**Given:** Shop network spans multiple realms: Stormhaven (Kingdom A), Temple District (Kingdom B - no direct portal connection)
**And:** Portal gateway network: Stormhaven → Arcane Quarter → Temple District (2-leg route)
**When:** PortalTransferOrder created: Stormhaven → Temple District
**Then:** System creates 2-leg transfer: Leg 1 = Stormhaven → Arcane Quarter, Leg 2 = Arcane Quarter → Temple District
**And:** Arcane Quarter acts as transfer hub (item briefly held in transit inventory)
**And:** Total transfer time = sum of both legs (4 hours total vs 2 hours for direct portal)

**Given:** Cultural Commerce Rules require customs check at realm border (Kingdom A → Kingdom B)
**Then:** System adds customs checkpoint at Arcane Quarter (border location)
**And:** Transfer delayed if customs approval required

### Scenario 8: Integration with Enchantment Refresh Cross-Shop Service
**Given:** Customer drops off enchanted item for refresh at "Stormhaven Branch"
**And:** Delyra's main workshop is at "Arcane Quarter"
**When:** Portal Shop staff creates RefreshOrder (from Enchantment Refresh PTE)
**Then:** PortalTransferOrder auto-created: Stormhaven → Arcane Quarter (item to workshop)
**And:** RefreshOrder status = "Awaiting Item Transfer"
**And:** Portal gateway scheduling coordinates transfer timing

**Given:** Refresh complete at workshop, customer requests pickup at "Market Square Branch"
**Then:** PortalTransferOrder created: Arcane Quarter → Market Square (completed item)
**And:** Customer notified: "Your refresh is complete, ready for pickup at Market Square Branch"
**And:** Cross-location service attribution tracked for sales reporting

### Scenario 9: Demand-Driven Production Integration with Multi-planar Work Centers
**Given:** LocationDemandAnalytics identifies trend: "Temple District demand for healing amulets +35% over past month"
**And:** Current workshop production plan has healing amulets at standard production rate
**When:** LocationDemandAnalyzer sends demand signal to Multi-planar Work Centers
**Then:** Workshop production planner adjusts: Increase healing amulet production by 30%
**And:** PortalTransferOrders scheduled to replenish Temple District inventory proactively
**And:** Workshop temporal scheduling allocates more time-accelerated production capacity to healing amulets

**Given:** Multiple shops show declining demand for "Fire enchantments" (seasonal shift)
**Then:** Workshop reduces fire enchantment production, reallocates capacity to rising demand categories

### Scenario 10: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Delyra Shop Manager"
**And:** User opens Location Card for "Stormhaven Branch"
**Then:** "Portal Operations" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Workshop')
**And:** FastTab shows: Portal gateway status, active transfers, capacity utilization, maintenance schedule
**And:** "Retail Optimization" FastTab shows: Demand patterns, cultural adaptation profile, sales trending
**And:** Link to PortalNetworkDashboard for fleet-wide view

**Given:** User opens Customer Card for frequent cross-location shopper
**Then:** "Portal Services" FastTab shows: Preferred location, cross-location purchase history, pickup preferences
**And:** Recent portal transfers for this customer visible

## Integration Points

### Depends On
- Nimbus Core: City registry for shop locations, cultural rules for retail adaptation
- Nimbus Manufacturing: Multi-location inventory, retail sales

### Cross-PTE
- Multi-planar Work Centers: Finished goods from workshop to shops, production driven by demand data
- Enchantment Refresh: Refresh service at any shop, cross-location demand tracking
