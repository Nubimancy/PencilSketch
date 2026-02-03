# Delyra's Multi-planar Work Centers - Extension Feature Spec

- **Object Range:** 59,000-59,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Manufacturing
- **Purpose:** Time-accelerated pocket dimension workshop management with temporal scheduling, cross-dimensional resource tracking, and reality-grounded quality assurance

## Features

### Time Stream Workshop Management
- Dual-timeline scheduling: map pocket dimension time to real-world calendar
- Time acceleration ratio configuration per work center
- Production capacity calculation accounting for temporal acceleration
- Work center status: operational, maintenance, temporal recalibration, anchor check
- Staff rotation scheduling (limited time in accelerated dimension before rest needed)

### Cross-Dimensional Resource Allocation
- Track material location across realities (normal storage vs. pocket dimension)
- Dimensional transit logging when materials cross boundaries
- Material stability tracking (behavior in accelerated time - some degrade, some stabilize)
- Staff dimensional assignment tracking
- Equipment allocation across dimensional work centers

### Reality-Grounded Quality Assurance
- Dimensional stability testing: items from accelerated time must work in normal reality
- Cross-dimensional quality checkpoints during production
- Temporal aging simulation: test how items behave over time in normal reality
- Quality defect tracking with dimensional context
- Certification stamp generation with dimensional testing results

## Objects

### Tables
- DimensionalWorkCenter - Pocket dimension work center profiles with time ratios
- TemporalSchedule - Dual-timeline production schedule mapping
- DimensionalTransitLog - Material/staff movement between realities
- MaterialStabilityRecord - Material behavior across dimensional boundaries
- DimensionalQualityTest - Cross-reality quality checkpoints and results
- TemporalAnchorStatus - Dimensional safety monitoring records

### Enums
- DimensionalStatus - Operational, Maintenance, Recalibrating, AnchorCheck, Offline
- StabilityRating - Stable, Sensitive, Volatile, Unstable
- TransitDirection - ToWorkshop, FromWorkshop
- TemporalTestResult - Stable, MinorDrift, SignificantDrift, Failed

### Table Extensions
- WorkCenterExt (Nimbus Manufacturing) - Add time acceleration ratio, dimensional status, safety check date
- ProductionOrderExt (Nimbus Manufacturing) - Add dimensional work center, real-world delivery vs. pocket dimension completion
- ItemExt (Nimbus Manufacturing) - Add dimensional stability rating, cross-reality testing requirement
- BOMLineExt (Nimbus Manufacturing) - Add dimensional transit requirement for components

### Pages
- DimensionalWorkCenterManagement (Page) - Configure and monitor pocket dimension workshops
- TemporalProductionScheduler (Page) - Plan production with dual-timeline visualization
- DimensionalTransitTracker (Page) - Monitor material/staff movement between realities
- CrossDimensionalQualityDashboard (Page) - Quality testing status across production
- TemporalAnchorMonitor (Page) - Dimensional safety status and alerts

### Codeunits
- TemporalScheduleCalculator - Convert between pocket dimension time and real-world time
- DimensionalTransitManager - Process and log cross-dimensional movements
- DimensionalQualityValidator - Execute cross-reality quality checks
- TemporalAnchorSafetyMonitor - Check dimensional stability, trigger alerts

## Implementation Sequence

This PTE builds on Nimbus Core Foundation and Nimbus Manufacturing. Must be built before Enchantment Refresh Services can leverage temporal scheduling.

### Build Order
1. **Phase 1 - Dimensional Work Center Foundation**
   - Enum definitions (DimensionalStatus, StabilityRating, TransitDirection, TemporalTestResult)
   - DimensionalWorkCenter, TemporalAnchorStatus tables
   - WorkCenter (BC Nimbus Manufacturing) extension with time acceleration ratio, dimensional status
   - DimensionalWorkCenterManagement page
   - TemporalAnchorSafetyMonitor codeunit

2. **Phase 2 - Temporal Scheduling System**
   - TemporalSchedule table
   - TemporalScheduleCalculator codeunit (dual-timeline conversion logic)
   - ProductionOrder extension with real-world delivery vs pocket dimension completion
   - TemporalProductionScheduler page
   - Staff rotation scheduling (limited time in accelerated dimension)

3. **Phase 3 - Cross-Dimensional Resource Tracking**
   - DimensionalTransitLog, MaterialStabilityRecord tables
   - Item extension with dimensional stability rating
   - BOMLine extension with dimensional transit requirement
   - DimensionalTransitManager codeunit
   - DimensionalTransitTracker page

4. **Phase 4 - Reality-Grounded Quality Assurance**
   - DimensionalQualityTest table
   - DimensionalQualityValidator codeunit
   - CrossDimensionalQualityDashboard page
   - Integration with Nimbus Manufacturing quality control
   - Temporal aging simulation testing

5. **Phase 5 - Material Stability Management**
   - Material behavior tracking across dimensional boundaries (some degrade, some stabilize)
   - Substitution recommendations for volatile materials
   - Provenance tracking for dimension-sensitive components
   - Integration with Enchantment Refresh for material stability feedback

6. **Phase 6 - Production-to-Shop Integration**
   - Integration with Portal Shop Management for demand-driven production
   - Finished goods portal transfer scheduling from workshop to retail locations
   - Capacity allocation based on shop demand patterns

### Dependencies Before Starting
- Nimbus Core Phase 1 complete (City Registry for workshop/shop locations)
- Nimbus Manufacturing Phase 1-3 complete (Work centers, production orders, BOM, quality control)

### Enables These Features
- Enchantment Refresh Services Phase 2 (temporal scheduling for time-accelerated refresh work)
- Portal Shop Management Phase 6 (demand-driven production planning)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 59,000-59,799
- [ ] WorkCenter (Nimbus Manufacturing) extended with time acceleration ratio (not custom work center table)
- [ ] ProductionOrder (Nimbus Manufacturing) extended with dual-timeline tracking
- [ ] DimensionalTransitLog captures material/staff movement with timestamps (both real-world and pocket dimension time)
- [ ] MaterialStabilityRecord tracks behavior across dimensional boundaries (stable, sensitive, volatile, unstable)
- [ ] Table relations: TemporalSchedule → ProductionOrder, DimensionalTransitLog → Item/Resource

### Business Logic Quality
- [ ] TemporalScheduleCalculator correctly converts between pocket dimension time and real-world calendar
- [ ] Time acceleration ratios validated (e.g., 5:1 means 5 days in dimension = 1 day real-world)
- [ ] Staff rotation scheduling prevents overexposure to accelerated time (health/safety limits)
- [ ] TemporalAnchorSafetyMonitor triggers alerts when dimensional stability degrades
- [ ] DimensionalQualityValidator ensures items from accelerated time work in normal reality
- [ ] Material stability logic accounts for different behaviors (some materials age faster, some slower in pocket dimension)

### Integration Quality
- [ ] Uses Nimbus Core City Registry for workshop and shop location metadata
- [ ] Extends Nimbus Manufacturing WorkCenter, ProductionOrder, BOMLine (not duplicate tables)
- [ ] Integrates with Nimbus Manufacturing quality control for cross-dimensional testing
- [ ] Provides temporal scheduling to Enchantment Refresh Services
- [ ] Receives demand data from Portal Shop Management for production planning
- [ ] Material stability data informs Enchantment Refresh material selection

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Workshop' for Delyra-specific features
- [ ] TemporalProductionScheduler shows dual-timeline visualization (pocket dimension vs real-world)
- [ ] DimensionalWorkCenterManagement displays time acceleration ratio, dimensional status, safety check date
- [ ] DimensionalTransitTracker shows material/staff location across realities with transit history
- [ ] CrossDimensionalQualityDashboard visualizes quality test results with dimensional context
- [ ] TemporalAnchorMonitor provides safety status with alert thresholds

### Code Quality
- [ ] Time conversion formulas documented with examples (5:1 ratio = 1 real-world hour = 5 pocket dimension hours)
- [ ] Dimensional stability ratings defined as constants (Stable = no degradation, Sensitive = minor drift, Volatile = significant drift, Unstable = fails)
- [ ] Staff rotation limits defined (e.g., max 8 hours accelerated time per staff per day)
- [ ] Temporal aging simulation logic documented (how items behave over time in normal reality after accelerated production)
- [ ] Error messages reference specific dimensional issues ("Material 'Aetherial Essence' rated Volatile, requires special handling in pocket dimension")

### Testing Readiness
- [ ] Test scenarios for temporal scheduling with different acceleration ratios
- [ ] Test scenarios for material stability across dimensional transit
- [ ] Test scenarios for staff rotation scheduling with health/safety limits
- [ ] Sample data: 3+ dimensional work centers with varying time ratios, 50+ items with different stability ratings

## Integration Dependency Visualization

```
Delyra's Multi-planar Work Centers (59,000-59,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Workshop location metadata, shop locations for transfer planning
│   └── Guild System → Used for: Portal mage coordination, staff dimensional assignments
│
├── Depends On: Nimbus Manufacturing (83,000-83,799)
│   ├── Work Center Foundation → Extended for: Time acceleration ratio, dimensional status, safety monitoring
│   ├── Production Orders → Extended for: Dual-timeline tracking (real-world delivery vs pocket dimension completion)
│   ├── BOM Management → Extended for: Material dimensional transit requirements, stability ratings
│   └── Quality Control → Extended for: Cross-dimensional quality testing, temporal aging simulation
│
├── Extends BC Native Tables (via Nimbus Manufacturing)
│   ├── WorkCenter → Add: Time acceleration ratio, dimensional status, temporal anchor safety check date
│   ├── ProductionOrder → Add: Real-world delivery date, pocket dimension completion date, dimensional work center reference
│   ├── Item → Add: Dimensional stability rating, cross-reality testing requirement
│   └── BOMLine → Add: Dimensional transit requirement, material stability override
│
├── Consumed By: Enchantment Refresh Services (60,000-60,799)
│   └── Temporal scheduling for time-accelerated refresh work, material stability data informs refresh process
│
├── Consumed By: Portal Shop Management (61,000-61,799)
│   └── Demand data drives production planning, finished goods portal transfer from workshop to shops
│
└── Enables Advanced Features
    ├── Rush processing via temporal acceleration (complete 7-day work in 1.4 real-world days at 5:1 ratio)
    ├── Material stability testing for enchantment quality optimization
    └── Cross-dimensional resource optimization (staff, equipment, materials)
```

## Test Scenarios

### Scenario 1: Temporal Schedule Calculation with Time Acceleration
**Given:** Dimensional Work Center "Pocket Forge Alpha" has time acceleration ratio = 5:1 (5 days in dimension = 1 day real-world)
**And:** Production order requires 10 days of work in pocket dimension
**When:** TemporalScheduleCalculator calculates real-world completion time
**Then:** Real-world time required = 2 days (10 dimension days / 5 ratio)
**And:** TemporalSchedule shows: Dimension start = 2025-02-01 00:00, Dimension end = 2025-02-11 00:00, Real-world end = 2025-02-03 00:00

**Given:** Same work center, Production order requires 3 days dimension work, Real-world deadline = Today + 12 hours
**Then:** System validates: 3 days / 5 ratio = 0.6 real-world days (14.4 hours) - NOT feasible within 12-hour deadline
**And:** Error: "Production requires 14.4 hours minimum, deadline is 12 hours - not feasible even with temporal acceleration"

### Scenario 2: Staff Rotation Scheduling with Health/Safety Limits
**Given:** Staff "Master Enchanter Aria" assigned to Pocket Forge Alpha (5:1 acceleration)
**And:** Safety policy: Maximum 8 hours accelerated time per staff per real-world day
**When:** Production order requires 40 hours dimension time (= 8 real-world hours at 5:1 ratio)
**Then:** System schedules Aria: 8 hours real-world shift = 40 hours dimension work (within safety limit)

**Given:** Production order requires 60 hours dimension time (= 12 real-world hours at 5:1 ratio)
**Then:** System splits work: Day 1 = 8 real-world hours (40 dimension hours), Day 2 = 4 real-world hours (20 dimension hours)
**And:** Mandatory rest period between shifts (no back-to-back accelerated time)

**Given:** Staff exceeds safety limit (e.g., emergency rush processing)
**Then:** System creates warning: "Aria exceeding recommended accelerated time exposure, health monitoring required"

### Scenario 3: Material Dimensional Stability and Transit Tracking
**Given:** Material "Standard Steel" has dimensional stability rating = Stable (no degradation in pocket dimension)
**And:** Material "Aetherial Essence" has rating = Volatile (degrades rapidly in accelerated time)
**When:** BOMLine for enchanted sword includes both materials
**Then:** System flags: "Aetherial Essence rated Volatile, recommend mixing in real-world workshop (not pocket dimension)"
**And:** Alternative BOM suggested with dimension-stable substitute

**Given:** Production proceeds with Aetherial Essence in pocket dimension (override approved)
**And:** DimensionalTransitLog records: ToWorkshop transit at 2025-02-01 08:00
**When:** 5 dimension days pass (= 1 real-world day at 5:1 ratio)
**Then:** MaterialPotencyMonitor (from Enchantment Refresh) recalculates potency: Aetherial Essence degraded from Fresh → Declining (accelerated aging)

### Scenario 4: Cross-Dimensional Quality Testing
**Given:** Enchanted item completed in Pocket Forge Alpha (5:1 acceleration)
**And:** Item requires dimensional stability testing before certification
**When:** DimensionalQualityValidator runs cross-reality quality checkpoint
**Then:** Test 1: Item functions correctly in pocket dimension (passed)
**And:** Test 2: Item transits to real-world, functions correctly (passed)
**And:** Test 3: Temporal aging simulation (item aged 30 real-world days, quality stable) (passed)
**And:** DimensionalQualityTest record created with result = Stable

**Given:** Item shows minor drift in temporal aging test (enchantment power reduced by 5% over 30 days)
**Then:** Test result = MinorDrift
**And:** Quality grade downgraded from Premium → Standard
**And:** Customer notification: "Item certified with minor temporal drift, enchantment potency may reduce slightly over time"

### Scenario 5: Rush Processing via Temporal Acceleration
**Given:** Standard RefreshOrder (from Enchantment Refresh PTE) requires 7 days normal production time
**And:** Customer requests rush completion in 1.5 real-world days
**When:** RefreshProcessEngine assigns work to Pocket Forge Alpha (5:1 ratio)
**Then:** System calculates: 1.5 real-world days * 5 ratio = 7.5 dimension days (sufficient for 7-day work)
**And:** TemporalSchedule created with rush timeline
**And:** Rush premium pricing applied (1.5x multiplier for temporal acceleration use)

**Given:** Work requires 14 days normal production, 2 real-world days deadline, 5:1 acceleration
**Then:** 2 real-world days * 5 ratio = 10 dimension days (insufficient for 14-day work)
**And:** System suggests: "Use Pocket Forge Beta (10:1 ratio)" or "Split work across multiple dimensional work centers"

### Scenario 6: Temporal Anchor Safety Monitoring
**Given:** Dimensional Work Center "Pocket Forge Alpha" operational for 90 days
**And:** Safety check interval = 30 days
**When:** TemporalAnchorSafetyMonitor runs daily check
**Then:** System detects: Last safety check = 32 days ago (overdue by 2 days)
**And:** Alert created: "Pocket Forge Alpha overdue for temporal anchor safety check, schedule immediately"
**And:** Work center status changes to AnchorCheck (no new production orders until check complete)

**Given:** Safety check completed, anchor stable
**Then:** Work center status returns to Operational
**And:** Next safety check scheduled in 30 days

**Given:** Safety check detects dimensional instability (minor anchor drift)
**Then:** Work center status = Recalibrating
**And:** Portal mage assigned from Guild system for recalibration work
**And:** All in-progress production orders paused until recalibration complete

### Scenario 7: Material Behavior Variation in Accelerated Time
**Given:** Material "Moonwood" has dimensional stability rating = Sensitive (ages slower in pocket dimension)
**And:** 30 days accelerated time exposure (= 6 real-world days at 5:1 ratio)
**When:** MaterialStabilityRecord tracks aging
**Then:** Real-world equivalent aging = 20 days (slower aging rate in dimension)
**And:** Material quality better than expected (aging slower than normal reality)

**Given:** Material "Dragon Scale" has rating = Volatile (ages faster in accelerated time)
**And:** Same 30 days accelerated exposure
**Then:** Real-world equivalent aging = 50 days (faster aging rate)
**And:** System warns: "Dragon Scale may degrade faster than planned, monitor quality closely"

### Scenario 8: Demand-Driven Production from Portal Shop Management
**Given:** LocationDemandAnalyzer (Portal Shop PTE) signals: "Stormhaven shop demand for healing amulets +40%"
**When:** Multi-planar Work Centers production planner receives demand signal
**Then:** System adjusts production schedule: Increase healing amulet production by 35%
**And:** Temporal scheduling allocates more pocket dimension capacity to healing amulets
**And:** PortalTransferOrder (Portal Shop PTE) scheduled to replenish Stormhaven shop inventory

**Given:** Multiple shops show declining demand for fire enchantments (seasonal shift)
**Then:** Production planner reduces fire enchantment allocation, reallocates to rising categories
**And:** Workshop capacity optimized across dimensional and normal work centers

### Scenario 9: Finished Goods Portal Transfer Integration
**Given:** Production order for "Enchanted Longsword" completes in Pocket Forge Alpha
**And:** Item transits to real-world workshop inventory
**And:** Portal Shop Management demand data shows: Harbor District shop needs this item
**When:** Production completes cross-dimensional quality testing (passed)
**Then:** PortalTransferOrder auto-created: Workshop → Harbor District shop
**And:** Portal gateway scheduling coordinates transfer timing
**And:** Shop inventory updated, item available for customer purchase

### Scenario 10: Integration with Enchantment Refresh Temporal Scheduling
**Given:** RefreshOrder #1234 (Enchantment Refresh PTE) requires 7-day refresh process
**And:** RefreshProcessEngine requests temporal scheduling for time compression
**When:** Multi-planar Work Centers assigns Pocket Forge Alpha (5:1 ratio)
**Then:** TemporalSchedule created: 7 dimension days = 1.4 real-world days
**And:** Material stability data checked: Refresh materials rated Stable (safe for pocket dimension)
**And:** RefreshOrder completes in 1.4 real-world days vs 7 days normal time

**Given:** Refresh requires material "Aetherial Essence" (rated Volatile)
**Then:** System recommends: "Material Prep step in normal reality workshop, Refresh step in pocket dimension (minimize volatile material exposure to accelerated time)"
**And:** Hybrid workflow: Some steps in dimension, some in normal reality

### Scenario 11: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Delyra Workshop Production Manager"
**And:** User opens WorkCenter Card for "Pocket Forge Alpha"
**Then:** "Dimensional Configuration" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Workshop')
**And:** FastTab shows: Time acceleration ratio (5:1), dimensional status (Operational), last safety check date, staff rotation schedule
**And:** Link to TemporalProductionScheduler for dual-timeline view
**And:** Link to TemporalAnchorMonitor for safety status

**Given:** User opens ProductionOrder Card for order using pocket dimension
**Then:** "Temporal Scheduling" FastTab shows: Real-world delivery date, pocket dimension completion date, time acceleration used
**And:** DimensionalTransitLog visible showing material movement between realities

## Integration Points

### Depends On
- Nimbus Core: City registry for shop locations
- Nimbus Manufacturing: Work center foundation, production orders, BOM, quality control

### Cross-PTE
- Enchantment Refresh: Refresh work uses temporal scheduling, material stability data informs refresh process
- Portal Shop Management: Finished goods transfer from workshop to shops, production uses shop demand data
