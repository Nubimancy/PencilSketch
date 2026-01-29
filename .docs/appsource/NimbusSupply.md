# Nimbus Supply - Extension Feature Spec

- **Object Range:** 81,000-81,799
- **Dependencies:** Nimbus Core Foundation
- **Purpose:** Advanced multi-location supply chain and logistics management for Bran and Thorin's businesses

## Features

### Multi-Location Inventory Management
- Location-based inventory tracking across warehouses, hubs, meetup points
- Location types: Distribution Center, Regional Hub, Meetup Point, Shared Facility, In-Transit
- Climate zone assignment per location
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
- LocationExt - Add climate zone, location type, capacity, realm, geographic challenge reference to standard Location
- ShippingAgentExt - Add transport mode, route difficulty capability
- TransferHeaderExt - Add route reference, estimated delivery, difficulty rating
- SalesHeaderExt - Add fulfillment location, shipping priority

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

## Integration Points

### Depends On
- Nimbus Core: City registry for location metadata, cultural commerce rules for route validation

### Consumed By
- Bran's PTEs: All 3 PTEs extend Supply routing, inventory, and shipping
- Thorin's PTEs: All 3 PTEs extend Supply inventory, warehouse, and distribution
- Enhanced Inventory PTE (shared Bran/Thorin): Extends inventory with magical preservation
