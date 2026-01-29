# Delyra's Enchantment Refresh Services - Extension Feature Spec

- **Object Range:** 60,000-60,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Manufacturing, Multi-planar Work Centers PTE
- **Purpose:** Complex enchantment refresh workflows, rare material tracking with temporal decay, and recurring service contract management

## Features

### Enchantment Refresh Workflow Management
- Multi-step refresh process templates (assessment, diagnosis, material prep, refresh, testing, certification)
- Step sequencing with timing constraints
- Refresh method selection based on enchantment type and degradation level
- Process status tracking with client notification at milestones
- Rush processing workflow with expedited steps and premium pricing
- Re-enchantment workflow for items where refresh is insufficient

### Enchantment Degradation Tracking
- Enchantment type catalog with expected degradation curves
- Effectiveness measurement at time of refresh
- Degradation rate prediction for scheduling future refreshes
- Alert generation when enchantments approach critical thresholds
- Historical degradation data for improving enchantment longevity

### Rare Material Management
- Material potency tracking with expiration/decay dates
- Dimensional stability classification (stable, sensitive, volatile)
- Source provenance tracking (supplier, region, harvest, sustainability certification)
- Substitution management when primary material unavailable
- Material reservation for scheduled refresh commitments
- Integration with Weltina's Haven for ethically sourced components

### Service Contract Management
- Refresh service contracts created at time of original sale or separately
- Contract terms: refresh frequency, pricing, priority level, material inclusion
- Automated scheduling of refresh appointments from contract terms
- Contract renewal management with proactive outreach
- Contract profitability analysis
- Bundled contracts for clients with multiple items

## Objects

### Tables
- RefreshProcessTemplate - Multi-step workflow definitions
- RefreshProcessStep - Individual steps with timing and sequencing
- RefreshOrder - Client refresh request with process instance
- EnchantmentType - Catalog with degradation profiles
- DegradationMeasurement - Effectiveness readings over time
- MaterialPotencyRecord - Potency tracking with decay dates
- MaterialProvenance - Source, harvest, certification chain
- RefreshServiceContract - Contract terms, schedules, pricing
- RefreshScheduleEntry - Scheduled refresh appointments

### Enums
- RefreshMethod - SimpleRenewal, EnhancedRefresh, FullReenchantment
- DegradationLevel - Full, Moderate, Low, Critical, Failed
- PotencyStatus - Fresh, Good, Declining, NearExpiry, Expired
- ContractStatus - Draft, Active, Suspended, Expired, Renewed

### Table Extensions
- ItemExt (Nimbus Manufacturing) - Add enchantment type, last refresh date, degradation status
- SalesHeaderExt - Add service contract reference, warranty registration
- BOMLineExt (Nimbus Manufacturing) - Add potency date, dimensional stability, provenance

### Pages
- RefreshOrderWorkspace (Page) - Manage active refresh orders through multi-step process
- RefreshOrderList (List) - Browse refresh orders
- EnchantmentDegradationMonitor (Page) - Track degradation across all items in circulation
- MaterialPotencyDashboard (Page) - Monitor material freshness and availability
- ServiceContractManagement (Page) - Create, manage, and renew contracts
- ServiceContractList (List) - Browse contracts
- RefreshSchedulingCalendar (Page) - Upcoming refreshes with material readiness
- EnchantmentTypeSetup (List) - Configure enchantment types with degradation profiles

### Codeunits
- RefreshProcessEngine - Advance refresh orders through templated steps
- DegradationPredictor - Forecast degradation and optimal refresh timing
- MaterialPotencyMonitor - Check potency dates, trigger reorder/alert
- ServiceContractScheduler - Generate refresh appointments from contract terms

## Integration Points

### Depends On
- Nimbus Core: Communication for client notifications
- Nimbus Manufacturing: Production scheduling, material management
- Work Centers PTE: Temporal scheduling, dimensional calibration for refresh work

### Cross-PTE
- Multi-planar Work Centers: Refresh uses temporal scheduling, material stability data
- Portal Shop Management: Refresh drop-off/pickup at any shop, cross-location demand tracking
- Weltina's Haven: Ethically sourced component purchasing
