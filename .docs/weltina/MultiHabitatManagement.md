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

## Integration Points

### Depends On
- Nimbus Core: City registry for institutions and Warden regions, guild management, communication
- Nimbus Exhibition: Event/program management, facility scheduling, project management
- Creature Care PTE: Species profiles, creature health status, breeding data

### Cross-PTE
- Creature Care: Species profiles drive habitat requirements, health affects educational eligibility
- Patron Auction: Educational data enriches impact reports, Warden missions provide provenance context
- Bran's Caravans: Creature migration intelligence sharing, Warden transport coordination
