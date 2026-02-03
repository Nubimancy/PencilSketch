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
- Lunar cycle timing optimization for enhanced enchantment quality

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
- Seasonal ingredient availability monitoring based on lunar cycles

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
- RefreshScheduleEntry - Scheduled refresh appointments

### Table Extensions (Using BC Native Tables)
- ServiceContract (BC 5965) - Extend for refresh service contracts with refresh frequency, material inclusion, priority levels
- ServiceContractLine (BC 5966) - Extend with enchantment-specific terms and quality guarantees
- ServiceItem (BC 5940) - Extend for enchanted items with degradation tracking, refresh history, warranty registration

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

## Implementation Sequence

This PTE builds on Nimbus Core Foundation, Nimbus Manufacturing, and the Multi-planar Work Centers PTE. Must be built after those foundations are complete.

### Build Order
1. **Phase 1 - Core Refresh Data Model**
   - Enum definitions (RefreshMethod, DegradationLevel, PotencyStatus, ContractStatus)
   - EnchantmentType, DegradationMeasurement tables
   - ServiceContract (BC 5965), ServiceContractLine (BC 5966), ServiceItem (BC 5940) extensions
   - EnchantmentTypeSetup page

2. **Phase 2 - Refresh Process Management**
   - RefreshProcessTemplate, RefreshProcessStep, RefreshOrder tables
   - RefreshProcessEngine codeunit
   - RefreshOrderWorkspace, RefreshOrderList pages
   - Integration with Nimbus Core Lunar Cycle for timing optimization

3. **Phase 3 - Degradation Tracking System**
   - DegradationPredictor codeunit
   - EnchantmentDegradationMonitor page
   - RefreshScheduleEntry table
   - ServiceContractScheduler codeunit for automated scheduling

4. **Phase 4 - Rare Material Management**
   - MaterialPotencyRecord, MaterialProvenance tables
   - MaterialPotencyMonitor codeunit
   - MaterialPotencyDashboard page
   - Integration with Weltina's Haven for ethically sourced components
   - Seasonal availability tracking using Nimbus Core Lunar Cycle

5. **Phase 5 - Service Contract Lifecycle**
   - ServiceContractManagement page
   - ServiceContractList page
   - Contract renewal workflows and profitability analysis
   - Integration with SalesHeader for warranty registration

6. **Phase 6 - Cross-PTE Integration**
   - Integration with Multi-planar Work Centers for temporal scheduling
   - Integration with Portal Shop Management for drop-off/pickup coordination
   - Refresh scheduling calendar with material readiness visualization

### Dependencies Before Starting
- Nimbus Core Phase 4 complete (Lunar Cycle Tracker for enchantment timing, ingredient availability)
- Nimbus Manufacturing Phase 1-3 complete (Production scheduling, material management)
- Multi-planar Work Centers Phase 1-2 complete (Temporal scheduling, dimensional calibration)

### Enables These Features
- Thorin's Ale Quality Tracking (barrel re-enchantment coordination)
- Bran's Arcane Scroll Processing (scroll preservation enchantment refresh)
- Portal Shop Management Phase 3 (refresh service at any shop location)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 60,000-60,799
- [ ] ServiceContract (BC 5965), ServiceContractLine (BC 5966), ServiceItem (BC 5940) extended (not custom tables)
- [ ] EnchantmentType has degradation curve definition fields (expected lifespan, decay rate formula)
- [ ] RefreshProcessStep has proper sequencing with timing constraints
- [ ] MaterialPotencyRecord tracks potency date with decay calculations
- [ ] Table relations: RefreshOrder → ServiceContract, DegradationMeasurement → EnchantmentType, MaterialProvenance → Item

### Business Logic Quality
- [ ] DegradationPredictor uses enchantment type-specific curves (different enchantments degrade differently)
- [ ] RefreshProcessEngine validates step sequencing and timing constraints
- [ ] MaterialPotencyMonitor triggers alerts when potency approaches expiry
- [ ] ServiceContractScheduler generates refresh appointments based on contract terms
- [ ] Lunar cycle integration affects enchantment quality (uses Core Foundation Lunar Cycle Tracker)
- [ ] Rush processing applies premium pricing multiplier correctly

### Integration Quality
- [ ] Uses Nimbus Core Lunar Cycle for optimal enchantment timing (full moon Silvara, specific conjunctions)
- [ ] Uses Nimbus Core Communication Hub for client notifications at milestones
- [ ] Uses Nimbus Manufacturing BOM for material requirements in refresh processes
- [ ] Integrates with Multi-planar Work Centers for temporal scheduling (time-accelerated dimension)
- [ ] Coordinates with Weltina's Haven for ethically sourced component purchasing
- [ ] Barrel re-enchantment coordination with Thorin's Ale Quality Tracking

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Workshop' for Delyra-specific features
- [ ] RefreshOrderWorkspace shows multi-step process with current status and next step
- [ ] EnchantmentDegradationMonitor visualizes degradation curves over time with trending
- [ ] MaterialPotencyDashboard shows potency status with expiry warnings
- [ ] RefreshSchedulingCalendar shows upcoming refreshes with material readiness indicators
- [ ] ServiceContractManagement has contract terms, renewal dates, profitability metrics

### Code Quality
- [ ] Degradation prediction formulas documented with examples (enchantment type + usage pattern)
- [ ] Degradation level thresholds defined as constants (Full >= 90%, Moderate >= 70%, Low >= 50%, Critical >= 30%, Failed < 30%)
- [ ] Refresh method selection logic documented (when SimpleRenewal vs EnhancedRefresh vs FullReenchantment)
- [ ] Material substitution logic handles dimensional stability differences
- [ ] Error messages reference specific enchantment issues ("Enchantment #12345 degraded to Critical, requires FullReenchantment")

### Testing Readiness
- [ ] Test scenarios for degradation prediction by enchantment type
- [ ] Test scenarios for lunar cycle timing optimization
- [ ] Test scenarios for material potency decay and substitution
- [ ] Sample data: 20+ enchantment types, 50+ active contracts, 10+ rare materials with varying decay rates

## Integration Dependency Visualization

```
Delyra's Enchantment Refresh Services (60,000-60,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Shop locations, client locations
│   ├── Lunar Cycle Tracker → Used for: Optimal enchantment timing, seasonal ingredient availability
│   └── Communication Hub → Used for: Client notifications at process milestones
│
├── Depends On: Nimbus Manufacturing (83,000-83,799)
│   ├── Production Scheduling → Used for: Refresh work capacity planning
│   ├── Material Management → Used for: Rare material tracking, BOM requirements
│   └── Quality Control → Extended for: Dimensional stability testing
│
├── Depends On: Multi-planar Work Centers PTE (59,000-59,799)
│   ├── Temporal Scheduling → Used for: Time-accelerated refresh work
│   ├── Dimensional Calibration → Used for: Material stability in pocket dimension
│   └── Cross-Dimensional Quality → Used for: Enchantment testing across realities
│
├── Extends BC Native Tables
│   ├── ServiceContract (BC 5965) → Refresh contracts: frequency, pricing, priority, material inclusion
│   ├── ServiceContractLine (BC 5966) → Enchantment-specific terms, quality guarantees
│   └── ServiceItem (BC 5940) → Enchanted items: degradation tracking, refresh history, warranty
│
├── Consumed By: Thorin's Ale Quality Tracking (62,000-62,799)
│   └── Barrel re-enchantment scheduling, barrel location tracking (at Delyra's workshop)
│
├── Consumed By: Bran's Arcane Scroll Processing (52,000-52,799)
│   └── Scroll preservation enchantment refresh, climate-based degradation tracking
│
├── Consumed By: Portal Shop Management (61,000-61,799)
│   └── Refresh drop-off/pickup at any shop, cross-location demand tracking
│
└── Coordinates With: Weltina's Haven PTE
    └── Ethically sourced component purchasing, sustainable material provenance tracking
```

## Test Scenarios

### Scenario 1: Enchantment Degradation Prediction and Scheduling
**Given:** Enchantment Type "Thermal Stabilization" has expected lifespan = 180 days, decay rate = linear
**And:** Barrel #5001 enchanted 150 days ago with Thermal Stabilization
**When:** DegradationPredictor calculates current effectiveness
**Then:** Effectiveness = 83% (Moderate degradation level)
**And:** System predicts Critical threshold (30%) in 24 days
**And:** System schedules refresh appointment in 15 days (before hitting Critical)

**Given:** Same enchantment, Barrel #5002 shows faster degradation (high usage pattern)
**And:** Currently at 70% after 120 days (faster than expected decay)
**Then:** System flags: "Barrel #5002 degrading faster than normal, recommend early refresh"
**And:** Historical degradation data sent to feedback loop for improving enchantment specs

### Scenario 2: Lunar Cycle Timing Optimization for Enhanced Quality
**Given:** RefreshOrder #1234 for "Moonweave Preservation" enchantment (Category = Alchemical)
**And:** Current lunar cycle: Silvara = Waxing Gibbous (full moon in 3 days)
**When:** RefreshProcessEngine schedules refresh steps
**Then:** System schedules critical enchantment step during Silvara full moon window
**And:** BusinessImpactAlert created: "Optimal enchantment window for RefreshOrder #1234: next 5 days"
**And:** Rush processing NOT applied (normal timing aligns with lunar window)

**Given:** Same refresh order, but customer requests rush processing outside optimal lunar window
**Then:** System displays warning: "Rush processing outside optimal lunar window may reduce enchantment quality from Premium to Standard"
**And:** Customer must acknowledge quality trade-off to proceed

### Scenario 3: Multi-Step Refresh Process with Client Notifications
**Given:** RefreshOrder #5678 follows template: Assessment → Diagnosis → Material Prep → Refresh → Testing → Certification
**And:** ServiceContract has notification preference = "Milestone notifications"
**When:** RefreshProcessEngine completes Assessment step
**Then:** System sends Communication Hub message to client: "Assessment complete: Moderate degradation detected, EnhancedRefresh recommended"
**And:** Client approves enhanced refresh method
**And:** Process advances to Diagnosis step with timing constraint: must complete within 2 days

**Given:** Material Prep step requires rare ingredient "Moonpetal Blossom"
**And:** MaterialPotencyDashboard shows Moonpetal = Declining (5 days until expiry)
**Then:** System reserves Moonpetal for this order, advances to Refresh step within 3 days

### Scenario 4: Material Potency Decay and Substitution
**Given:** Rare material "Aetherial Essence" has dimensional stability = Volatile, potency date = 2025-02-15
**And:** Today is 2025-02-10 (5 days until expiry)
**When:** MaterialPotencyMonitor runs daily check
**Then:** System creates alert: "Aetherial Essence potency = NearExpiry, use within 5 days or waste"
**And:** Alert triggers ServiceContractScheduler to prioritize orders requiring this material

**Given:** Aetherial Essence expires before order can be processed
**And:** MaterialProvenance table shows substitution: "Planar Essence" (dimensional stability = Sensitive)
**Then:** System suggests substitution with quality impact warning
**And:** Client approval required for material substitution in ServiceContract terms

### Scenario 5: Re-enchantment Workflow When Refresh Insufficient
**Given:** RefreshOrder #9999 assessed: Enchantment degradation = Failed (below 30%)
**When:** RefreshProcessEngine runs diagnostic step
**Then:** System recommends: "Refresh insufficient, FullReenchantment required"
**And:** RefreshOrder converted to production order for new enchantment (uses Manufacturing BOM)
**And:** Original enchantment archived in degradation history for analysis

**Given:** FullReenchantment workflow initiated
**Then:** Multi-planar Work Centers temporal scheduling used for time-accelerated production
**And:** Dimensional stability testing required before certification (Cross-Dimensional Quality checks)

### Scenario 6: Service Contract Automated Scheduling
**Given:** ServiceContract #2020 terms: Refresh frequency = 90 days, Priority = High, Material inclusion = Full
**And:** Last refresh date = 2025-01-01
**When:** ServiceContractScheduler runs on 2025-03-15 (75 days after last refresh)
**Then:** System creates RefreshScheduleEntry for 2025-04-01 (90-day mark)
**And:** System reserves required materials based on contract BOM
**And:** Client notification sent 10 days before scheduled refresh: "Scheduled refresh approaching for Contract #2020"

**Given:** Contract expiry approaching (30 days remaining)
**Then:** System generates renewal reminder with contract profitability analysis
**And:** Suggested renewal terms based on degradation history

### Scenario 7: Rush Processing with Premium Pricing
**Given:** Standard RefreshOrder with normal timing = 7 days (Assessment 1 day, Diagnosis 1 day, Material Prep 2 days, Refresh 2 days, Testing 1 day)
**And:** Standard pricing = 500 gold
**When:** Client requests rush processing (complete in 3 days)
**Then:** RefreshProcessEngine validates expedited timeline feasibility
**And:** System calculates rush premium: 500 gold * 1.5x = 750 gold
**And:** Multi-planar Work Centers temporal acceleration used to compress timeline

**Given:** Rush timeline conflicts with material potency constraints
**Then:** System blocks rush processing: "Rush timeline not feasible, Moonpetal requires 2-day stabilization period"

### Scenario 8: Barrel Re-enchantment Coordination with Thorin's Ale Quality Tracking
**Given:** Thorin's BarrelReenchantmentScheduler creates work order for Barrel #3001
**And:** Barrel status changes to "Scheduled for Re-enchantment"
**When:** Barrel arrives at Delyra's workshop (location tracking updates)
**Then:** System creates RefreshOrder linked to Thorin's barrel asset record
**And:** RefreshOrder follows barrel-specific template: Inspection → Cleaning → Re-enchantment → Testing → Certification
**And:** Barrel location tracked: "At Delyra's Workshop" in both systems (Thorin's Ale Quality + Enchantment Refresh)

**Given:** Re-enchantment complete, Testing step passed
**Then:** System sends notification to Thorin's system: "Barrel #3001 re-enchantment complete, ready for pickup"
**And:** Barrel status updates to "InService", BarrelEnchantmentRecord created with new enchantment date

### Scenario 9: Cross-Shop Refresh Drop-off via Portal Shop Management
**Given:** Customer drops off enchanted item at Portal Shop "Stormhaven Branch" for refresh
**And:** Delyra's main workshop is in "Arcane Quarter"
**When:** Portal Shop staff creates RefreshOrder
**Then:** PortalTransferOrder created to move item from Stormhaven to Arcane Quarter workshop
**And:** RefreshOrder status = "Awaiting Item Transfer"
**And:** Portal gateway scheduling coordinates transfer timing

**Given:** Refresh complete at workshop
**And:** Customer requested pickup at "Harbor District Branch" (different from drop-off location)
**Then:** PortalTransferOrder created to move completed item to Harbor District
**And:** Customer notification: "Your refresh is complete, ready for pickup at Harbor District Branch"

### Scenario 10: Ethically Sourced Component Integration with Weltina's Haven
**Given:** MaterialProvenance for "Rare Feather" requires sustainability certification
**And:** RefreshOrder #7777 requires Rare Feather
**When:** Material Prep step initiates
**Then:** System checks Weltina's Haven inventory for certified sustainable source
**And:** Purchase order created through Weltina's Haven if material not in stock
**And:** MaterialProvenance record updated with source, harvest date, certification chain

**Given:** Weltina's Haven flags ingredient as "Endangered, limited availability"
**Then:** System suggests alternative refresh method not requiring this ingredient
**And:** Client approval required to proceed with endangered component

### Scenario 11: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Delyra Workshop Manager"
**And:** User opens ServiceContract Card for refresh contract
**Then:** "Enchantment Services" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Workshop')
**And:** FastTab shows: Refresh frequency, enchantment type, degradation history, material inclusion terms
**And:** Link to RefreshSchedulingCalendar for upcoming appointments
**And:** Contract profitability metrics visible

## Integration Points

### Depends On
- Nimbus Core: Communication for client notifications, lunar cycle tracker for enchantment timing optimization
- Nimbus Manufacturing: Production scheduling, material management
- Work Centers PTE: Temporal scheduling, dimensional calibration for refresh work

### Cross-PTE
- Multi-planar Work Centers: Refresh uses temporal scheduling, material stability data
- Portal Shop Management: Refresh drop-off/pickup at any shop, cross-location demand tracking
- Weltina's Haven: Ethically sourced component purchasing
