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
