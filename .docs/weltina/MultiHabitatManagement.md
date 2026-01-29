# Weltina's Multi-Habitat Management - Extension Feature Spec

- **Object Range:** 58,000-58,799
- **Dependencies:** Nimbus Core Foundation, Nimbus Exhibition, Advanced Creature Care Protocols PTE
- **Purpose:** Climate-controlled habitat management, educational program integration, Warden guild coordination, and research collaboration

## Features

### Habitat Environmental Management
- Habitat profile definitions: climate zone, temperature range, humidity, lighting, terrain, size
- Environmental monitoring: track actual vs. required conditions per habitat
- Creature-to-habitat assignment with species compatibility validation
- Capacity management based on species space requirements
- Maintenance scheduling: cleaning, terrain renewal, environmental equipment
- Seasonal adjustment management

### Educational Program Integration
- Program scheduling coordinated with creature availability (breeding, health, stress status)
- Habitat access scheduling for visitor groups with capacity limits
- Age-appropriate content tagging and program templates
- Multi-institutional partnership tracking: contract terms, curriculum, schedules
- Visitor safety protocol management per habitat type
- Educational impact measurement: pre/post assessments
- Research collaboration coordination: project tracking, publications, data sharing

### Warden Guild Coordination
- Territory assignment: geographic regions with species expertise matching
- Mission management: assignment, briefing, field reporting, debrief, performance assessment
- Contract management: collection contracts with sustainability quotas, compensation
- Performance tracking: success rates, safety record, ethical compliance scores
- Equipment management: field equipment assignment and maintenance
- Cross-regional deployment optimization based on seasonal creature availability

## Objects

### Tables
- HabitatProfile - Environmental requirements and configuration
- HabitatConditionLog - Environmental monitoring records
- HabitatCreatureAssignment - Creature-to-habitat mapping with dates
- EducationalProgramTemplate - Curriculum with age/institution targeting
- EducationalPartnership - Institutional agreements with terms and schedules
- EducationalSession - Scheduled program delivery instances
- WardenTerritory - Geographic assignments with species expertise
- WardenMission - Field operation records
- WardenPerformanceRecord - Mission outcomes and compliance scores
- ResearchProject - Academic collaboration tracking
- ResearchPublication - Publication records from research partnerships

### Enums
- HabitatType - Tropical, Arctic, Volcanic, Aquatic, Underground, Forest, Desert, Grassland
- MissionStatus - Planned, Briefed, InProgress, Completed, Aborted
- MissionType - Collection, Relocation, Survey, EmergencyResponse, Research
- PartnershipStatus - Proposed, Active, OnHold, Completed, Terminated

### Table Extensions
- CreatureProfileExt (Creature Care PTE) - Add current habitat, educational interaction eligibility
- CityExt (Nimbus Core) - Add educational institution details, Warden territory region
- GuildMemberExt (Nimbus Core) - Add Warden-specific fields (territory, species expertise, certifications)

### Pages
- HabitatManagementDashboard (Page) - All habitats with condition status and occupancy
- HabitatConfigurationSetup (Card) - Environmental requirements per habitat
- HabitatList (List) - Browse habitats
- EducationalProgramPlanner (Page) - Design and schedule programs with creature availability
- PartnershipManagement (List) - Institutional partnership tracking
- WardenOperationsCenter (Page) - Territory overview, active missions, deployment
- WardenMissionManagement (Page) - Mission planning, execution, debrief
- ResearchProjectTracker (List) - Collaboration status, milestones, publications

### Codeunits
- HabitatAssignmentValidator - Check species compatibility and capacity before assignment
- EducationalAvailabilityEngine - Determine creature availability based on health/stress/breeding
- WardenDeploymentOptimizer - Suggest assignments based on expertise, location, requirements
- MissionComplianceChecker - Validate outcomes against sustainability quotas and ethics

## Implementation Sequence

This PTE extends Nimbus Core, Nimbus Exhibition, and Advanced Creature Care Protocols. Build after those foundations are complete.

### Build Order
1. **Phase 1 - Habitat Environmental Foundation**
   - Enum definitions (HabitatType, MissionStatus, MissionType, PartnershipStatus)
   - HabitatProfile, HabitatConditionLog tables
   - HabitatCreatureAssignment table
   - HabitatAssignmentValidator codeunit
   - HabitatManagementDashboard, HabitatConfigurationSetup, HabitatList pages

2. **Phase 2 - Educational Program Integration**
   - EducationalProgramTemplate, EducationalPartnership, EducationalSession tables
   - EducationalAvailabilityEngine codeunit (integrates with Creature Care health/stress data)
   - City (BC 9) extension for educational institution details
   - EducationalProgramPlanner, PartnershipManagement pages

3. **Phase 3 - Warden Guild Coordination**
   - WardenTerritory, WardenMission, WardenPerformanceRecord tables
   - GuildMemberExt (Nimbus Core) for Warden-specific fields
   - WardenDeploymentOptimizer, MissionComplianceChecker codeunits
   - Integration with Patron Auction sustainability quotas
   - WardenOperationsCenter, WardenMissionManagement pages

4. **Phase 4 - Research Collaboration**
   - ResearchProject, ResearchPublication tables
   - Integration with Nimbus Exhibition Project Management
   - ResearchProjectTracker page

5. **Phase 5 - Cross-PTE Integration**
   - CreatureProfileExt (Creature Care) for current habitat, educational eligibility
   - Integration with Patron Auction for Warden mission provenance context
   - Integration with Bran's Caravans for creature transport coordination

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Guild Management)
- Nimbus Exhibition complete (Event management, Project management, Facility scheduling)
- Advanced Creature Care Protocols Phase 1-3 complete (Species profiles, health data, behavioral tracking)

### Enables These Features
- Patron Auction Management Phase 5 (uses educational impact data for patron reporting)
- Cross-hero coordination: Warden transport with Bran's Caravan Fleet

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 58,000-58,799
- [ ] CityExt (Nimbus Core) extended for educational institutions and Warden territories
- [ ] GuildMemberExt (Nimbus Core) extended for Warden-specific fields (not custom Warden table)
- [ ] CreatureProfileExt (Creature Care) extended for current habitat, educational interaction eligibility
- [ ] Table relations: HabitatCreatureAssignment → HabitatProfile/Resource, WardenMission → WardenTerritory
- [ ] EducationalPartnership tracks contract terms, curriculum, schedules

### Business Logic Quality
- [ ] HabitatAssignmentValidator checks species compatibility and capacity before creature assignment
- [ ] EducationalAvailabilityEngine uses Creature Care health/stress/breeding data for creature eligibility
- [ ] WardenDeploymentOptimizer suggests assignments based on expertise, location, seasonal availability
- [ ] MissionComplianceChecker validates Warden outcomes against Patron Auction sustainability quotas
- [ ] Environmental monitoring tracks actual vs. required habitat conditions with alerting
- [ ] Seasonal adjustment management handles climate zone changes

### Integration Quality
- [ ] Uses Nimbus Core City Registry for educational institutions and Warden regions
- [ ] Uses Nimbus Core Guild Management for Warden coordination (GuildMemberExt)
- [ ] Uses Nimbus Exhibition Event Management for educational program scheduling
- [ ] Uses Nimbus Exhibition Project Management for research collaboration tracking
- [ ] Uses Advanced Creature Care species profiles, health data, behavioral tracking
- [ ] Feeds educational impact data to Patron Auction Management for patron reporting
- [ ] Coordinates with Bran's Caravans for creature transport (Warden missions)

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Conservation' for Weltina-specific features
- [ ] HabitatManagementDashboard shows all habitats with condition status, occupancy, capacity
- [ ] EducationalProgramPlanner visualizes creature availability based on health/stress/breeding
- [ ] WardenOperationsCenter provides territory overview, active missions, deployment optimization
- [ ] ResearchProjectTracker shows collaboration status, milestones, publications
- [ ] HabitatConfigurationSetup displays environmental requirements per habitat with species validation

### Code Quality
- [ ] Habitat assignment validation logic documented with species compatibility examples
- [ ] Educational availability engine logic explained (health + stress + breeding eligibility criteria)
- [ ] Warden deployment optimization algorithm documented (expertise matching + location + seasonal factors)
- [ ] Mission compliance checking logic handles sustainability quotas from Patron Auction PTE
- [ ] Error messages reference specific habitats and creatures ("Habitat Arctic A at 95% capacity. Fire Drake assignment exceeds limit by 200 sq meters.")

### Testing Readiness
- [ ] Test scenarios for habitat capacity management with species space requirements
- [ ] Test scenarios for educational creature availability based on health/stress
- [ ] Test scenarios for Warden deployment optimization with expertise matching
- [ ] Sample data: 15+ habitats, 30+ educational sessions, 10+ Warden territories, 20+ missions

## Integration Dependency Visualization

```
Weltina's Multi-Habitat Management (58,000-58,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Educational institution details, Warden territory regions
│   ├── Guild Management → Extended for: Warden guild coordination, species expertise, certifications
│   ├── Communication Hub → Used for: Institutional partnership communications, research collaboration
│   └── Climate Hierarchy → Used for: Habitat environmental requirement validation
│
├── Depends On: Nimbus Exhibition (82,000-82,799)
│   ├── Event Management → Used for: Educational program scheduling, partner institution events, exclusive tours
│   ├── Facility Scheduling → Used for: Habitat access scheduling, visitor capacity limits
│   └── Project Management → Used for: Research collaboration tracking, publication milestones
│
├── Depends On: Advanced Creature Care Protocols (56,000-56,799)
│   ├── Species Profiles → Used for: Habitat environmental requirements, space needs, social behavior
│   ├── Creature Health Data → Used for: Educational interaction eligibility, stress-based availability
│   ├── Behavioral Tracking → Used for: Visitor safety protocol management, program scheduling
│   └── Breeding Data → Used for: Creature availability (exclude breeding/nesting creatures from programs)
│
├── Extends Nimbus Core Tables
│   ├── CityExt → Educational institution details, Warden territory region assignments
│   └── GuildMemberExt → Warden-specific: territory, species expertise, certifications, performance tracking
│
├── Extends Creature Care Tables
│   └── CreatureProfileExt → Current habitat assignment, educational interaction eligibility flags
│
├── Consumed By: Patron Auction Management (57,000-57,799)
│   └── Educational impact data feeds patron reporting, Warden mission data provides component provenance context
│
├── Coordinates With: Bran's Caravans (51,000-51,799)
│   └── Creature migration intelligence sharing, Warden transport coordination for field missions
│
└── Cross-PTE Integration
    ├── Creature Care: Species profiles drive habitat design, health affects educational eligibility
    ├── Patron Auction: Educational data enriches impact reports, Warden data provides provenance
    └── Bran's Caravans: Warden transport coordination, creature relocation logistics
```

## Test Scenarios

### Scenario 1: Habitat Capacity Management with Species Space Requirements
**Given:** HabitatProfile "Tropical Rainforest A" has total capacity = 5000 sq meters
**And:** Species "Emerald Tree Python" requires 100 sq meters per creature
**And:** Species "Rainforest Parrot" requires 50 sq meters per creature
**And:** Current assignments: 30 Tree Pythons (3000 sq meters), 35 Parrots (1750 sq meters), total = 4750 sq meters
**When:** User attempts to assign 5 more Tree Pythons (500 sq meters)
**Then:** System blocks assignment with error "Habitat Tropical Rainforest A exceeds capacity: 5250/5000 sq meters (250 sq meters over)"
**And:** System suggests: "Reduce occupancy or expand habitat capacity"

**Given:** Same habitat, user assigns 3 Parrots (150 sq meters, total = 4900 sq meters)
**Then:** System allows assignment and displays warning "Habitat near capacity: 4900/5000 sq meters (100 sq meters remaining)"

### Scenario 2: Educational Creature Availability Based on Health and Stress
**Given:** Creature "Moonwing" (Species = Lunar Moth Dragon) has health status = Healthy, behavioral state = Normal
**And:** EducationalSession "School Visit - Grade 5" scheduled for tomorrow
**When:** EducationalAvailabilityEngine checks creature availability
**Then:** Moonwing flagged as Available for educational interaction

**Given:** Same creature, CreatureBehavioralLog shows behavioral state = Stressed (Coprus full moon approaching)
**Then:** EducationalAvailabilityEngine flags Moonwing as Unavailable with reason "Creature behavioral stress due to lunar cycle"
**And:** EducationalProgramPlanner suggests alternative creatures for School Visit

**Given:** Creature "Emberwing" (Phoenix) has BreedingRecord showing reproductive status = Nesting
**Then:** Emberwing flagged as Unavailable with reason "Breeding/nesting period. Resume educational programs after hatch + 30 days."

### Scenario 3: Warden Deployment Optimization with Expertise Matching
**Given:** WardenTerritory "Frozen Tundra" requires species expertise = Arctic creatures
**And:** GuildMember "Ranger Frost" has Warden certifications: Arctic Survival, Ice Drake Handling
**And:** GuildMember "Ranger Ember" has certifications: Desert Navigation, Fire Salamander Handling (no Arctic expertise)
**And:** WardenMission "Ice Drake Survey" in Frozen Tundra needs assignment
**When:** WardenDeploymentOptimizer suggests assignments
**Then:** System recommends Ranger Frost (expertise match: Arctic + Ice Drake)
**And:** System flags Ranger Ember as unsuitable (missing Arctic expertise)

### Scenario 4: Mission Compliance Validation Against Sustainability Quotas
**Given:** WardenMission "Phoenix Feather Collection" in territory "Volcanic Isles"
**And:** Patron Auction HarvestingQuota for Phoenix feathers = 8 per month, currently 6 used
**And:** Mission plan: collect 5 Phoenix feathers
**When:** MissionComplianceChecker validates mission against quotas
**Then:** System blocks mission with error "Mission exceeds Phoenix harvesting quota: planned 5 + current 6 = 11/8 in period"
**And:** System suggests: "Reduce collection to 2 feathers or wait for quota reset (5 days)"

**Given:** Same mission, plan reduced to 2 feathers
**Then:** System approves mission: "Quota status: NearLimit after mission (8/8 used)"

### Scenario 5: Habitat Environmental Monitoring and Alerting
**Given:** HabitatProfile "Arctic Enclosure B" requires temperature range = -10°C to 5°C, humidity = 60-80%
**And:** HabitatConditionLog shows actual conditions: temperature = 8°C, humidity = 55%
**When:** System runs environmental monitoring check
**Then:** System creates alert "Arctic Enclosure B environmental deviation: Temperature 8°C exceeds maximum 5°C, humidity 55% below minimum 60%"
**And:** Alert sent to facility maintenance team for equipment check
**And:** Educational programs in this habitat suspended until conditions normalized

### Scenario 6: Educational Partnership Contract Management
**Given:** EducationalPartnership with "Royal Academy of Natural Sciences"
**And:** Contract terms: 50 student visits per year, curriculum focus = conservation biology, scheduled monthly
**And:** Current year: 45 visits completed, 5 remaining
**When:** User schedules new EducationalSession for Royal Academy (visit #46)
**Then:** System displays contract status "45/50 visits used. 5 visits remaining in contract year (ends 2025-12-31)"

**Given:** User attempts to schedule visit #51
**Then:** System blocks scheduling with error "Partnership contract limit reached (50 visits). Renew contract or create new agreement."

### Scenario 7: Research Collaboration Tracking and Publication Management
**Given:** ResearchProject "Phoenix Breeding Optimization" with partner "University of Arcane Studies"
**And:** Project milestones: Data collection (completed), Analysis (in progress), Publication (pending)
**And:** ResearchPublication "Genetic Diversity in Captive Phoenix Populations" linked to project
**When:** User opens ResearchProjectTracker
**Then:** Project shows: 2/3 milestones completed, publication status = Draft, expected publication date = 2025-06-01
**And:** Project data shared with Patron Auction for impact reporting (research outcomes funded by patrons)

### Scenario 8: Seasonal Habitat Adjustment Management
**Given:** HabitatProfile "Desert Enclosure A" has seasonal adjustments: summer cooling required (temperature max = 40°C), winter heating (temperature min = 20°C)
**And:** Current season = Summer
**When:** System runs seasonal adjustment check
**Then:** HabitatConditionLog validates temperature against summer maximum (40°C)
**And:** If temperature exceeds 40°C, alert created: "Desert Enclosure A summer cooling insufficient"

**Given:** Season transition to Winter (detected via date)
**Then:** System updates habitat validation criteria: check temperature against winter minimum (20°C)
**And:** Maintenance schedule auto-adjusts: activate heating systems, deactivate summer cooling

### Scenario 9: Warden Performance Tracking and Compliance Scoring
**Given:** Warden "Ranger Frost" completed 10 missions over past 6 months
**And:** WardenPerformanceRecord shows: 8 successful, 1 partial success, 1 aborted (safety concern)
**And:** MissionComplianceChecker ethical compliance scores: 9 missions fully compliant, 1 mission minor violation (quota reporting delay)
**When:** User opens WardenOperationsCenter performance view
**Then:** Ranger Frost performance summary: Success rate = 80% (8/10), Safety record = 100% (no incidents), Compliance score = 95% (9/10 fully compliant)
**And:** System recommends: "High performer eligible for advanced territory assignments"

**Given:** Warden "Ranger Shadow" has compliance score = 70% (3 quota violations)
**Then:** System flags for review: "Compliance below acceptable threshold (75%). Additional training required."

### Scenario 10: Cross-Realm Educational Program Coordination
**Given:** EducationalSession "Inter-Realm Conservation Summit" involves institutions from 3 realms (City A, City B, City C)
**And:** Nimbus Core Communication Hub coordinates cross-realm messaging
**And:** Creatures from multiple habitats (Arctic, Tropical, Desert) featured in program
**When:** EducationalProgramPlanner schedules session
**Then:** System validates creature availability across all habitats
**And:** System coordinates communications via Communication Hub: session invites sent to all 3 institutions
**And:** HabitatProfile access scheduling ensures no conflicts (capacity limits per habitat)

### Scenario 11: ApplicationArea UI Filtering
**Given:** User is assigned Profile = "Weltina Conservation Manager"
**And:** User opens Location Card (BC 14) for "Conservation Sanctuary - Habitat 1"
**Then:** "Habitat Management" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Conservation')
**And:** FastTab shows: Habitat type, climate zone, environmental requirements, current occupancy, capacity status
**And:** Links to: Creature assignments, environmental condition log, maintenance schedule, educational program schedule
**And:** Integration with Nimbus Exhibition: facility scheduling for visitor access, event management for educational sessions

## Integration Points

### Depends On
- Nimbus Core: City registry for institutions and Warden regions, guild management, communication
- Nimbus Exhibition: Event/program management, facility scheduling, project management
- Creature Care PTE: Species profiles, creature health status, breeding data

### Cross-PTE
- Creature Care: Species profiles drive habitat requirements, health affects educational eligibility
- Patron Auction: Educational data enriches impact reports, Warden missions provide provenance context
- Bran's Caravans: Creature migration intelligence sharing, Warden transport coordination
