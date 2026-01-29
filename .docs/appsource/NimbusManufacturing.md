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
- ProductionOrderHeader - Production order master data
- ProductionOrderLine - Production order line items
- BOMHeader - Bill of materials header
- BOMLine - BOM components
- WorkCenterProfile - Work center definitions
- WorkCenterScheduleEntry - Scheduled work center usage
- QualityCheckpoint - Quality check definitions
- QualityMeasurement - Recorded quality readings
- QualityIncident - Quality failure records
- CustomOrder - Custom commission master data
- CustomOrderSpecification - Detailed specifications per commission
- RetailLocationProfile - Retail location configuration

### Enums
- ProductionOrderStatus - Planned, Released, InProgress, Completed, Cancelled
- QualityResult - Pass, Fail, ConditionalPass, Retest
- CustomOrderStatus - Inquiry, Quoted, Approved, InProduction, Completed, Delivered
- WorkCenterStatus - Operational, Maintenance, Offline

### Table Extensions
- ItemExt - Add production category, quality requirements, retail display data
- LocationExt - Add retail profile, demand pattern data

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

## Integration Points

### Depends On
- Nimbus Core: City registry for retail locations, guild coordination for workshop staff, cultural rules for location-specific retail

### Consumed By
- Delyra's PTEs: Work centers, enchantment refresh, portal shops all extend Manufacturing
