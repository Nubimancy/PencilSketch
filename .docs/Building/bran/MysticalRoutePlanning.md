# Bran's Mystical Route Planning - Extension Feature Spec

- **Object Range:** 50,000-50,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Supply
- **Purpose:** Inter-realm route calculation with geographic challenges, portal shipping integration, and multi-dimensional delivery tracking

## Features

### Inter-Realm Route Calculation
- Geographic difficulty algorithms accounting for elevation, climate, magical barriers
- Multi-leg route optimization combining land, portal, and sea segments
- Cultural commerce rule validation per route segment
- Dynamic route adjustment based on real-time threat conditions
- Route difficulty scoring incorporating monster activity, weather, political status
- Lunar cycle integration for route danger adjustments (dual dark moon warnings)

### Portal-Based Shipping Integration
- Portal service provider registry with capacity and pricing
- Portal availability checking and scheduling
- Portal reservation management
- Cost comparison: portal vs. traditional routes for each shipment
- Portal capacity management (weight limits, creature restrictions)

### Multi-Dimensional Delivery Tracking
- Real-time location updates via scrying integration
- Cross-realm tracking visibility for customers
- Event logging: departed, portal transition, customs clearance, route change, arrived
- Estimated arrival recalculation based on route progress and conditions
- Delivery confirmation with sign-off

## Objects

### Tables
- RouteSegmentDetail - Break routes into legs with geographic/difficulty data
- PortalService - Available portal services with capacity and pricing
- PortalReservation - Scheduled portal usage
- TrackingEvent - Detailed shipment progress events
- GeographicChallengeSetup - Difficulty ratings and modifiers per route segment type

### Table Extensions
- TransferHeaderExt - Add route calculation fields, portal routing option, tracking reference
- LocationExt - Add realm metadata, geographic challenge type, portal accessibility
- ShippingAgentExt - Add portal service indicator, dimensional capability

### Pages
- RoutePlanningWorkspace (Page) - Design and optimize multi-leg routes with difficulty visualization
- PortalServiceList (List) - Browse available portal services
- PortalReservationList (List) - Manage portal bookings
- ShipmentTrackingPortal (Page) - Customer-facing tracking view
- GeographicChallengeSetup (List) - Configure difficulty ratings

### Codeunits
- AdvancedRouteCalculator - Calculate optimal routes with geographic challenges and portal options
- PortalServiceIntegration - Manage portal reservations and availability
- TrackingEventManager - Create, update, and distribute tracking events
- GeographicDifficultyEngine - Score route segments by geographic challenge

## Implementation Sequence

This PTE extends Nimbus Core and Nimbus Supply. Build after those foundations are complete.

### Build Order
1. **Phase 1 - Geographic Challenge & Difficulty Engine**
   - Enum definitions (RouteDifficultyLevel, TransportMode, TrackingEventType)
   - GeographicChallengeSetup table
   - GeographicDifficultyEngine codeunit
   - Integration with Nimbus Supply RouteHeader for difficulty metadata
   - Integration with Nimbus Core Lunar Cycle for route danger adjustments

2. **Phase 2 - Route Calculation System**
   - RouteSegmentDetail table
   - AdvancedRouteCalculator codeunit
   - LocationExt for realm metadata, geographic challenge type
   - RoutePlanningWorkspace page with difficulty visualization

3. **Phase 3 - Portal Shipping Integration**
   - PortalService, PortalReservation tables
   - ShippingAgentExt for portal service indicator, dimensional capability
   - PortalServiceIntegration codeunit
   - PortalServiceList, PortalReservationList pages

4. **Phase 4 - Tracking & Event Management**
   - TrackingEvent table
   - TransferHeaderExt for route calculation fields, portal routing, tracking reference
   - TrackingEventManager codeunit
   - ShipmentTrackingPortal page for customer-facing visibility

5. **Phase 5 - Multi-Hero UI Pattern**
   - ApplicationArea = 'Nubimancy-Logistics' for Bran-specific features
   - Profile configuration for Logistics Coordinator role
   - FastTab organization on Transfer Order, Location Card
   - Route difficulty visualization and portal comparison UI

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Climate Hierarchy)
- Nimbus Core Phase 4 complete (Lunar Cycle Tracker for dual dark moon warnings)
- Nimbus Supply Phase 2 complete (Route Planning System foundation)

### Enables These Features
- Caravan Festival Coordination PTE (uses route profitability and difficulty data)
- Arcane Scroll Processing PTE Phase 2 (scrying-based tracking integration)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 50,000-50,799
- [ ] RouteSegmentDetail has proper relationship to Nimbus Supply RouteHeader
- [ ] PortalService and PortalReservation tables follow BC document pattern
- [ ] TrackingEvent table includes event timestamp, location, event type fields
- [ ] GeographicChallengeSetup properly references City and Route data
- [ ] Table relations defined: RouteSegmentDetail → RouteHeader, TrackingEvent → TransferHeader

### Business Logic Quality
- [ ] AdvancedRouteCalculator integrates geographic difficulty + lunar cycle danger
- [ ] GeographicDifficultyEngine scores routes by elevation, climate, magical barriers
- [ ] Portal cost comparison accounts for speed vs. cost tradeoff
- [ ] Dual dark moon warnings trigger route danger level adjustments
- [ ] Route validation checks cultural commerce rules from Core Foundation
- [ ] Multi-leg route optimization handles portal capacity constraints

### Integration Quality
- [ ] Uses Nimbus Core City Registry for route endpoints and geographic data
- [ ] Uses Nimbus Core Lunar Cycle Tracker for dual dark moon conjunction warnings
- [ ] Uses Nimbus Core Cultural Rules for route segment validation
- [ ] Extends Nimbus Supply RouteHeader (not duplicate route table)
- [ ] TrackingEvent feeds into Arcane Scroll Processing scrying updates
- [ ] Portal integration coordinates with Delyra's Portal Services (if available)

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Logistics' for all Bran route planning features
- [ ] RoutePlanningWorkspace visualizes multi-leg routes with difficulty color coding
- [ ] ShipmentTrackingPortal provides customer-facing view (no internal operations exposed)
- [ ] Portal vs. traditional route comparison shows cost, time, capacity side-by-side
- [ ] Geographic challenge visualization uses FactBoxes for route segment detail
- [ ] Lunar cycle warnings prominently displayed on route planning pages

### Code Quality
- [ ] Route difficulty algorithm documented with examples (elevation + climate + barriers)
- [ ] Lunar cycle integration calculates danger multipliers (dual dark moon = 2.0x)
- [ ] Portal capacity validation prevents overbooking
- [ ] Tracking event creation timestamps match actual event occurrence, not system time
- [ ] Error messages reference specific route issues ("Route STORM→FROST crosses volcanic region rated Red")

### Testing Readiness
- [ ] Test scenarios for multi-leg route calculation with portal segments
- [ ] Test scenarios for lunar cycle danger adjustments on specific dates
- [ ] Test scenarios for geographic challenge difficulty scoring
- [ ] Sample data: 15+ routes, 5+ portal services, 20+ tracking events

## Integration Dependency Visualization

```
Bran's Mystical Route Planning (50,000-50,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Route endpoints, geographic data, realm metadata
│   ├── Lunar Cycle Tracker → Used for: Dual dark moon warnings, route danger adjustments
│   ├── Cultural Commerce Rules → Used for: Route segment validation, customs clearance
│   └── Climate Hierarchy → Inherited through Supply for route difficulty modeling
│
├── Depends On: Nimbus Supply (81,000-81,799)
│   ├── RouteHeader/Segment → Extended for: Advanced route calculation with difficulty scoring
│   ├── Location Extensions → Used for: Geographic challenge type, portal accessibility
│   ├── ShippingAgent Extensions → Used for: Portal service indicator, dimensional capability
│   └── TransferHeader → Extended for: Route calculation fields, portal routing option
│
├── Extends BC Native Tables
│   ├── Location (BC 14) → Add: Realm metadata, geographic challenge type, portal accessibility
│   ├── ShippingAgent (BC 291) → Add: Portal service indicator, dimensional capability
│   └── TransferHeader (BC 5740) → Add: Route reference, portal routing, tracking reference
│
├── Consumed By: Caravan Festival Coordination (52,000-52,799)
│   └── Route profitability uses difficulty data, cultural compliance validates route selection
│
├── Consumed By: Arcane Scroll Processing (51,000-51,799)
│   └── Scrying updates inform tracking events, preservation requirements influence route selection
│
└── Coordinates With: Delyra's Portal Services (60,000-60,799)
    └── Portal reservation management, portal capacity scheduling
```

## Test Scenarios

### Scenario 1: Multi-Leg Route Calculation with Geographic Challenges
**Given:** Origin = "Stormhaven", Destination = "Floating City of Arcanum"
**And:** RouteSegment 1: Stormhaven → Mountain Pass (100 km, elevation gain 2000m, difficulty = Orange)
**And:** RouteSegment 2: Mountain Pass → Arcanum (50 km, floating city access, difficulty = Red)
**When:** AdvancedRouteCalculator calculates optimal route
**Then:** System returns 2-segment route with total distance = 150 km
**And:** Overall difficulty = Red (highest difficulty across segments)
**And:** Geographic challenges flagged: Elevation (segment 1), Floating City (segment 2)
**And:** Cost multiplier = 1.8x (weighted by segment difficulty and distance)

### Scenario 2: Portal vs. Traditional Route Cost Comparison
**Given:** Route "Stormhaven to Frosthaven" via land = 500 km, 25 hours, difficulty Red, cost 1000 gold
**And:** Portal service "Arcane Gateway Co." offers direct portal = instant, capacity 5000 kg, cost 800 gold
**And:** Shipment weight = 3000 kg (within portal capacity)
**When:** User views route options for transfer order
**Then:** System displays comparison table:
  | Mode      | Time     | Cost      | Difficulty | Capacity OK |
  |-----------|----------|-----------|------------|-------------|
  | Land      | 25 hours | 1000 gold | Red        | Yes         |
  | Portal    | Instant  | 800 gold  | N/A        | Yes (3000/5000 kg) |
**And:** System recommends portal route (faster + cheaper)

**Given:** Same route, shipment weight = 6000 kg (exceeds portal capacity)
**Then:** Portal option grayed out with note "Exceeds portal capacity (6000 kg > 5000 kg limit)"

### Scenario 3: Dual Dark Moon Route Danger Adjustment
**Given:** Route "Mountain Pass" has base difficulty = Yellow
**And:** Current lunar cycle shows Silvara and Coprus both approaching new moon (conjunction in 2 days)
**And:** LunarCycleEngine from Core Foundation issues BusinessImpactAlert type = RouteDanger
**When:** User plans transfer order using Mountain Pass route
**Then:** System displays warning "Dual dark moon conjunction approaching: Route danger elevated from Yellow → Red (Feb 10-12, 2025)"
**And:** Route difficulty temporarily adjusted to Red with 2.0x danger multiplier
**And:** Estimated transit time increased by 30% (extra caution required)
**And:** Alternative routes suggested if available

### Scenario 4: Cultural Commerce Route Validation
**Given:** Route segment crosses from "Kingdom A" to "Kingdom B"
**And:** Kingdom B has cultural rule: "Sacred items require customs blessing (3-day delay)"
**And:** Transfer order includes Item "Ancient Tome" (Item Category = Sacred Relics)
**When:** AdvancedRouteCalculator validates route
**Then:** System adds 3-day customs delay to estimated arrival time
**And:** System creates note on transfer order: "Customs clearance required at Kingdom B border (Sacred Relics)"
**And:** Route segment flagged with customs icon in route visualization

**Given:** Same route, Item "Steel Sword" (Category = Weapons, Prohibited in Kingdom B)
**Then:** System blocks route selection with error "Weapons prohibited in Kingdom B (route segment 2 destination)"
**And:** System suggests alternative routes avoiding Kingdom B

### Scenario 5: Scrying-Based Tracking Event Integration
**Given:** Transfer order in transit via route "Hub A → Hub B → Destination"
**And:** Caravan departed Hub A 2 days ago, expected at Hub B today
**And:** Scrying update received: "Caravan delayed at Mountain Pass due to rockslide"
**When:** TrackingEventManager processes scrying update
**Then:** TrackingEvent created: Type = RouteChange, Location = "Mountain Pass", Event = "Delayed - Rockslide"
**And:** Estimated arrival recalculated: +1 day delay
**And:** Customer notification sent via ShipmentTrackingPortal
**And:** Alternative route suggested if delay exceeds acceptable threshold

### Scenario 6: Portal Reservation Management
**Given:** Portal service "Mystic Gateway Ltd." has capacity = 10 reservations/day
**And:** 9 reservations already booked for tomorrow
**And:** User creates transfer order with portal routing for tomorrow
**When:** PortalServiceIntegration checks availability
**Then:** System creates PortalReservation for last available slot
**And:** PortalReservation status = Confirmed, time slot assigned
**And:** Transfer order updated with confirmed portal reservation reference

**Given:** Same scenario, 10 reservations already booked (fully booked)
**Then:** System displays "Portal fully booked for tomorrow. Next available: day after tomorrow."
**And:** User can choose: wait for portal or switch to traditional route

### Scenario 7: Geographic Difficulty Scoring with Multiple Challenges
**Given:** Route segment "Desert Crossing" has geographic challenges: Desert terrain, Extreme heat, Sandstorms
**And:** GeographicChallengeSetup defines: Desert = +20 difficulty points, Heat = +15 points, Sandstorms = +25 points
**When:** GeographicDifficultyEngine scores this segment
**Then:** Total difficulty score = 60 points
**And:** Difficulty rating = Orange (score 50-75 = Orange threshold)
**And:** Required capabilities flagged: Heat resistance, Sand navigation, Weather monitoring
**And:** Only shipping agents with these capabilities selectable for this route

### Scenario 8: Multi-Dimensional Delivery Tracking (Customer View)
**Given:** Customer "Arcane University" has transfer order in transit
**And:** TrackingEvents:
  - Day 1: Departed Hub A
  - Day 2: Portal transition (Hub A → Portal Gateway)
  - Day 3: Customs clearance at Kingdom B border
  - Day 4: Route change (detour via alternate route)
  - Day 5: Arrived Hub B
**When:** Customer accesses ShipmentTrackingPortal
**Then:** Customer sees timeline visualization with all 5 events
**And:** Current location shown: Hub B (last event)
**And:** Estimated final delivery: 2 days from now (recalculated based on route change)
**And:** Customer cannot see internal operations (costs, difficulty ratings, etc.)

### Scenario 9: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Bran Logistics Coordinator"
**And:** User opens Transfer Order page
**Then:** "Route Planning" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Logistics')
**And:** FastTab shows: Route segments, difficulty visualization, portal vs. traditional comparison
**And:** Lunar cycle warnings displayed if applicable
**And:** Geographic challenge icons shown per segment

## Integration Points

### Depends On
- Nimbus Core: City registry for geographic data, cultural rules for route validation, lunar cycle tracker for route danger adjustments
- Nimbus Supply: Route foundation, transfer orders, shipping agents

### Cross-PTE
- Arcane Scroll Processing: Scrying updates inform route tracking
- Caravan Festival Coordination: Route profitability drives route selection
- Thorin's Community Event Orchestration: Shared multi-modal route data
- Enhanced Inventory (shared PTE): Preservation requirements influence route selection
