# Weltina's Advanced Creature Care Protocols - Extension Feature Spec

- **Object Range:** 56,000-56,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Exhibition
- **Purpose:** Living inventory management for magical creatures with health, behavior, lifecycle, breeding, and species compatibility tracking

## Features

### Living Inventory Tracking
- Individual creature profiles: species, origin, provenance, acquisition method
- Lifecycle stage tracking: egg, juvenile, adolescent, adult, elderly with stage-specific care
- Health status monitoring: current condition, chronic conditions, injury history, treatments
- Behavioral status: stress indicators, social behavior, enrichment response, temperament
- Reproductive status: breeding eligibility, mating history, gestation, offspring records
- Feeding records: dietary requirements per species and individual, consumption tracking
- Lunar cycle behavioral monitoring and care adjustments

### Species Management
- Species profile database: habitat needs, diet, social behavior, known health risks
- Climate and environmental requirements per species (temperature, humidity, light, terrain)
- Species interaction compatibility matrix (safe enclosure sharing)
- Endangered status tracking and conservation priority
- Breeding compatibility and genetic diversity monitoring
- Growth stage definitions and expected timelines per species
- Species-specific lunar cycle sensitivity profiles

### Veterinary Care Management
- Scheduled examination calendar per creature
- Treatment recording: diagnosis, treatment plan, medications, follow-up
- Medical clearance workflows for breeding, visitor interaction, transport
- Cumulative health risk assessment (pattern detection)
- Medication inventory and prescription management
- Specialist referral management

## Objects

### Tables
- SpeciesProfile - Species-level reference data (no BC equivalent)
- CreatureHealthLog - Health observations and measurements
- CreatureBehavioralLog - Behavioral observations and assessments
- VeterinaryRecord - Examinations, diagnoses, treatments
- BreedingRecord - Mating events, gestation, offspring
- SpeciesCompatibilityMatrix - Interaction safety ratings between species
- FeedingRecord - Dietary tracking per creature
- LifecycleStageDefinition - Stage definitions per species with care requirements
- MedicationRecord - Medications administered with dosage and schedule

### Table Extensions (Using BC Native Tables)
- Resource (BC 156) - Extend for individual creature profiles with species, lifecycle stage, health status, behavioral flags, reproductive status
- Item (BC 27) - Alternative approach: Extend Item for creatures treated as "living inventory" with lot tracking for individual creature identification

### Enums
- LifecycleStage - Egg, Juvenile, Adolescent, Adult, Elderly
- HealthStatus - Healthy, MinorIssue, UnderTreatment, Critical, Recovering, Palliative
- BehavioralState - Normal, Stressed, Aggressive, Lethargic, Breeding, Nesting
- CompatibilityRating - Safe, Supervised, Separated, Dangerous
- ConservationPriority - Common, Monitored, Vulnerable, Endangered, Critical

### Table Extensions
- ResourceExt (Nimbus Exhibition) - Add creature profile reference for scheduling
- CityExt (Nimbus Core) - Add creature sourcing region data

### Pages
- CreatureProfileCard (Card) - Comprehensive individual creature view
- CreatureList (List) - All creatures with status filters
- SpeciesProfileSetup (Card) - Species-level reference data management
- SpeciesList (List) - Browse species profiles
- HealthMonitoringDashboard (Page) - Population-level health overview
- VeterinaryWorkspace (Page) - Examination and treatment management
- BreedingProgramManagement (Page) - Mating plans, gestation tracking, offspring
- SpeciesCompatibilitySetup (Page) - Interaction safety matrix
- FeedingSchedule (Page) - Daily feeding management

### Codeunits
- CreatureLifecycleEngine - Manage stage transitions and age-based care changes
- HealthRiskAssessor - Detect patterns in health history
- BreedingCompatibilityCalculator - Genetic diversity and mating pair recommendations
- SpeciesCompatibilityValidator - Check enclosure assignments for safety

## Implementation Sequence

This PTE extends Nimbus Core and Nimbus Exhibition. Build after those foundations are complete.

### Build Order
1. **Phase 1 - Species Data Model**
   - Enum definitions (LifecycleStage, HealthStatus, BehavioralState, CompatibilityRating, ConservationPriority)
   - SpeciesProfile table
   - LifecycleStageDefinition table
   - SpeciesCompatibilityMatrix table
   - SpeciesProfileSetup, SpeciesList, SpeciesCompatibilitySetup pages

2. **Phase 2 - Creature Tracking Core**
   - Resource (BC 156) extension for individual creature profiles
   - CreatureHealthLog, CreatureBehavioralLog tables
   - CreatureLifecycleEngine codeunit
   - CreatureProfileCard, CreatureList pages

3. **Phase 3 - Health & Veterinary**
   - VeterinaryRecord, MedicationRecord tables
   - HealthRiskAssessor codeunit
   - Integration with Nimbus Core Lunar Cycle for behavioral monitoring
   - VeterinaryWorkspace, HealthMonitoringDashboard pages

4. **Phase 4 - Breeding Management**
   - BreedingRecord table
   - BreedingCompatibilityCalculator codeunit
   - BreedingProgramManagement page

5. **Phase 5 - Feeding & Care Operations**
   - FeedingRecord table
   - Item (BC 27) extension for dietary requirement tracking
   - FeedingSchedule page

6. **Phase 6 - Cross-PTE Integration**
   - Integration with Multi-Habitat Management for habitat assignments
   - Integration with Patron Auction Management for harvesting quotas
   - Species health data feeds sustainability enforcement

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Lunar Cycle Tracker)
- Nimbus Exhibition complete (Resource scheduling, CRM)

### Enables These Features
- Patron Auction Management PTE Phase 2 (uses creature health data for harvesting quotas)
- Multi-Habitat Management PTE Phase 2 (uses species profiles for habitat requirements)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 56,000-56,799
- [ ] Resource (BC 156) extended for creature profiles (not custom creature table)
- [ ] Item (BC 27) extended for dietary requirement tracking
- [ ] SpeciesProfile has proper primary key (Species Code[20])
- [ ] Table relations: CreatureHealthLog → Resource, BreedingRecord → Resource (parent/offspring)
- [ ] Conservation priority enum values align with industry standards (IUCN Red List categories)

### Business Logic Quality
- [ ] CreatureLifecycleEngine transitions creatures through stages based on species-specific timelines
- [ ] HealthRiskAssessor detects patterns across health history (recurring conditions, seasonal issues)
- [ ] BreedingCompatibilityCalculator validates genetic diversity before mating recommendations
- [ ] SpeciesCompatibilityValidator checks enclosure safety before habitat assignment
- [ ] Lunar cycle integration affects behavioral monitoring (uses Core Foundation Lunar Cycle Tracker)
- [ ] Feeding schedules account for lifecycle stage and individual health conditions

### Integration Quality
- [ ] Uses Nimbus Core Lunar Cycle for creature behavioral monitoring and care adjustments
- [ ] Uses Nimbus Core City Registry for creature sourcing regions (CityExt)
- [ ] Uses Nimbus Exhibition Resource scheduling for veterinary examinations
- [ ] Extends ResourceExt from Exhibition for creature-to-event scheduling
- [ ] Feeds health data to Patron Auction Management for harvesting quota adjustments
- [ ] Provides species profiles to Multi-Habitat Management for habitat design

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Conservation' for Weltina-specific features
- [ ] CreatureProfileCard shows lifecycle stage, health status, behavioral state prominently
- [ ] HealthMonitoringDashboard provides population-level health overview with filtering
- [ ] BreedingProgramManagement visualizes genetic diversity and mating compatibility
- [ ] FeedingSchedule shows daily feeding requirements grouped by species/lifecycle stage
- [ ] SpeciesCompatibilitySetup displays matrix view for enclosure safety planning

### Code Quality
- [ ] Lifecycle stage transitions documented with species-specific examples
- [ ] Health risk pattern detection logic explained (recurring conditions, seasonal patterns)
- [ ] Genetic diversity calculations documented with breeding eligibility thresholds
- [ ] Compatibility rating criteria clearly defined (Safe = same diet/temperament, Supervised = compatible with oversight, etc.)
- [ ] Error messages reference specific creatures and species ("Phoenix #PX-001 not eligible for breeding: genetic diversity below 0.7 threshold")

### Testing Readiness
- [ ] Test scenarios for lifecycle stage transitions by species
- [ ] Test scenarios for health pattern detection across multiple creatures
- [ ] Test scenarios for breeding compatibility with genetic diversity validation
- [ ] Sample data: 10+ species, 50+ creatures, 20+ health records, 10+ breeding events

## Integration Dependency Visualization

```
Weltina's Advanced Creature Care Protocols (56,000-56,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Creature sourcing regions, conservation program locations
│   ├── Lunar Cycle Tracker → Used for: Behavioral monitoring, care adjustments during moon phases
│   └── Guild System → Used for: Veterinary specialist coordination, Warden guild integration
│
├── Depends On: Nimbus Exhibition (82,000-82,799)
│   ├── Resource Scheduling → Used for: Veterinary examination scheduling, creature availability for events
│   ├── CRM → Extended for: Patron-sponsored creature tracking
│   └── ResourceExt → Extended for: Creature-to-event assignment validation
│
├── Extends BC Native Tables
│   ├── Resource (BC 156) → Creature profiles: species, lifecycle stage, health status, behavioral flags, reproductive status
│   ├── Item (BC 27) → Dietary requirement tracking for feeding schedules
│   └── CityExt (Nimbus Core) → Creature sourcing region data
│
├── Consumed By: Patron Auction Management (57,000-57,799)
│   └── Creature health data informs harvesting quotas, harvesting history feeds health monitoring
│
├── Consumed By: Multi-Habitat Management (58,000-58,799)
│   └── Species profiles drive habitat requirements, health status affects educational eligibility
│
└── Cross-PTE Integration
    ├── Patron Auction: Patron-sponsored creatures have harvesting restrictions, health data adjusts sustainability quotas
    └── Multi-Habitat: Species compatibility drives enclosure assignments, behavioral data affects visitor access
```

## Test Scenarios

### Scenario 1: Lifecycle Stage Transition by Species
**Given:** Creature "Frostfang" (Species = "Arctic Wyrm") is currently lifecycle stage = Juvenile
**And:** Arctic Wyrm species has lifecycle definition: Juvenile stage = 2-5 years, transitions to Adolescent at 5 years
**And:** Frostfang hatched 5 years ago (today is transition date)
**When:** CreatureLifecycleEngine runs daily lifecycle check
**Then:** System transitions Frostfang to lifecycle stage = Adolescent
**And:** System updates care requirements: diet changes from 2 meals/day → 3 meals/day, enclosure size requirement increases
**And:** System creates notification for veterinary exam (required at stage transitions)

### Scenario 2: Health Pattern Detection Across Creatures
**Given:** Species "Phoenix" has 5 creatures in population
**And:** 3 Phoenix creatures have CreatureHealthLog records showing respiratory issues during Silvara new moon phases
**When:** HealthRiskAssessor runs pattern detection
**Then:** System identifies correlation: Phoenix + Silvara new moon = increased respiratory risk
**And:** System creates BusinessImpactAlert: "Phoenix population shows respiratory sensitivity during Silvara new moon. Schedule preventive care 2 days before next new moon."
**And:** Alert visible to veterinary staff for proactive intervention

### Scenario 3: Breeding Compatibility with Genetic Diversity Validation
**Given:** Creature "Emberwing" (Species = Phoenix, Gender = Female) is breeding eligible
**And:** Creature "Flamecrest" (Species = Phoenix, Gender = Male) is breeding eligible
**And:** BreedingCompatibilityCalculator calculates genetic diversity score = 0.85 (above 0.7 threshold)
**When:** User creates BreedingRecord pairing Emberwing + Flamecrest
**Then:** System validates compatibility and allows pairing
**And:** System creates gestation tracking record with expected hatch date based on Phoenix species profile

**Given:** Same setup, but genetic diversity score = 0.65 (below 0.7 threshold)
**When:** User attempts same pairing
**Then:** System blocks pairing with error "Genetic diversity below minimum threshold (0.7). Select different mate to maintain population health."

### Scenario 4: Species Compatibility for Enclosure Safety
**Given:** Habitat "Arctic Enclosure A" currently houses Species "Arctic Wyrm"
**And:** SpeciesCompatibilityMatrix shows: Arctic Wyrm + Frost Phoenix = Safe (compatible diet, temperature, temperament)
**And:** SpeciesCompatibilityMatrix shows: Arctic Wyrm + Fire Drake = Dangerous (temperature conflict, aggressive interaction)
**When:** User attempts to assign "Frost Phoenix #FP-001" to Arctic Enclosure A
**Then:** System validates compatibility = Safe and allows assignment

**When:** User attempts to assign "Fire Drake #FD-001" to same enclosure
**Then:** System blocks assignment with error "Fire Drake incompatible with Arctic Wyrm (rating: Dangerous). Assign to separate enclosure."

### Scenario 5: Lunar Cycle Behavioral Monitoring and Care Adjustment
**Given:** Species "Lunar Moth Dragon" has lunar sensitivity profile: highly stressed during Coprus full moon
**And:** Creature "Moonwing" (Species = Lunar Moth Dragon) has behavioral state = Normal
**And:** Current lunar cycle: Coprus = Waxing Gibbous (full moon in 2 days)
**When:** System runs lunar cycle care adjustment check (from Core Foundation Lunar Cycle Tracker)
**Then:** System creates BusinessImpactAlert: "Lunar Moth Dragon behavioral stress expected during Coprus full moon (Feb 10-12). Reduce visitor interaction, increase enrichment activities."
**And:** System updates CreatureBehavioralLog for Moonwing: behavioral state = Stressed (proactive)
**And:** Educational program scheduler blocks Moonwing from visitor programs during this period

### Scenario 6: Feeding Schedule by Lifecycle Stage and Health Condition
**Given:** Creature "Scalewort" (Species = Swamp Basilisk, Lifecycle = Elderly)
**And:** Swamp Basilisk elderly stage has dietary requirements: 1 meal/day, low-protein diet
**And:** Scalewort has chronic health condition: arthritis (requires calcium supplement)
**When:** System generates daily feeding schedule
**Then:** FeedingRecord created: 1 meal/day, diet = low-protein swamp greens + calcium supplement
**And:** Feeding schedule shows special care note: "Elderly + arthritis: monitor eating speed, warm food to room temperature"

### Scenario 7: Veterinary Medical Clearance for Breeding
**Given:** Creature "Thunderclaw" (Species = Storm Eagle) is breeding eligible by age
**And:** VeterinaryRecord shows last examination 6 months ago
**And:** Medical clearance workflow requires exam within 30 days before breeding
**When:** User attempts to create BreedingRecord for Thunderclaw
**Then:** System blocks breeding with error "Medical clearance required. Schedule veterinary examination before breeding."
**And:** System suggests next available exam slot from Resource scheduling (Nimbus Exhibition integration)

**Given:** Same creature, VeterinaryRecord shows exam 15 days ago with clearance = Approved
**Then:** System allows breeding record creation

### Scenario 8: Conservation Priority and Endangered Status Tracking
**Given:** Species "Silver Unicorn" has conservation priority = Endangered
**And:** Population count = 3 creatures (below critical threshold of 5)
**When:** HealthMonitoringDashboard loads
**Then:** Silver Unicorn population flagged with warning: "Endangered species below critical population threshold"
**And:** System recommends: "Prioritize breeding program, coordinate with external conservation partners"
**And:** Patron Auction Management receives restriction: harvesting quota for Silver Unicorn = 0 (prohibited for endangered species)

### Scenario 9: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Weltina Conservation Manager"
**And:** User opens Resource Card (BC 156) for Creature "Frostfang"
**Then:** "Creature Profile" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Conservation')
**And:** FastTab shows: Species, lifecycle stage, health status, behavioral state, reproductive status, conservation priority
**And:** Links to: Health log, behavioral log, veterinary records, breeding records, feeding schedule
**And:** Integration with Nimbus Exhibition: creature availability for educational programs

## Integration Points

### Depends On
- Nimbus Core: City registry for sourcing regions, lunar cycle tracker for creature behavior monitoring
- Nimbus Exhibition: Resource scheduling, CRM

### Cross-PTE
- Patron Auction Management: Creature health data informs harvesting quotas, harvesting history feeds health monitoring
- Multi-Habitat Management: Species profiles drive habitat requirements, health status affects educational eligibility
