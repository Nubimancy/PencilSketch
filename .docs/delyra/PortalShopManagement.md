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

## Integration Points

### Depends On
- Nimbus Core: City registry for shop locations, cultural rules for retail adaptation
- Nimbus Manufacturing: Multi-location inventory, retail sales

### Cross-PTE
- Multi-planar Work Centers: Finished goods from workshop to shops, production driven by demand data
- Enchantment Refresh: Refresh service at any shop, cross-location demand tracking
