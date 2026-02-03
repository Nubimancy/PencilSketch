# Nimbus Exhibition - Extension Feature Spec

- **Object Range:** 82,000-82,799
- **Dependencies:** Nimbus Core Foundation
- **Purpose:** Comprehensive event, tournament, and service management for Rini and Weltina's businesses

## Features

### Event & Tournament Management
- Event definitions with type, dates, location, capacity
- Event scheduling with resource and facility booking
- Event status lifecycle (Planning, Open, Active, Completed, Cancelled)
- Event categories and classification
- Multi-event season management

### Registration & Participant Tracking
- Participant registration workflows
- Registration entry with status tracking
- Qualification requirements and validation
- Participant history and relationship tracking
- Group/team registration support

### Facility & Resource Scheduling
- Facility definitions with capacity and capability
- Resource booking with conflict detection
- Facility maintenance scheduling
- Shared facility cost management
- Equipment tracking and assignment

### Service Project Management
- Project definitions with milestones and tasks
- Project assignment and team management
- Project status tracking and reporting
- Budget tracking per project
- Time and expense recording

### Educational Program Coordination
- Program definitions with curriculum outline
- Session scheduling and instructor assignment
- Enrollment management
- Partnership tracking with educational institutions

### Customer Relationship Management
- Contact and relationship tracking
- Interaction logging
- Relationship classification and tier management
- Communication history

## Objects

### Tables
- ExhibitionSetup - Module configuration
- EventHeader - Event master data (custom table for complex event management)
- EventScheduleEntry - Scheduled time slots within events
- RegistrationEntry - Participant registrations
- FacilityProfile - Facility definitions (extends concepts beyond BC Location/Resource)
- ProjectMilestone - Project milestones (BC doesn't have native milestone tracking)
- ProgramSession - Scheduled sessions within educational programs
- ProgramEnrollment - Participant enrollment records

### Table Extensions (Using BC Native Tables)
- Job (BC 167) - Extend for service projects with event/conservation context, milestone tracking
- JobTask (BC 1001) - Extend with task templates, dependencies, approval workflows
- Resource (BC 156) - Extend for facility bookings, capability flags, conflict detection
- ServiceHeader (BC 5900) - Extend for educational programs, curriculum tracking, institutional partnerships
- InteractionLogEntry (BC 5065) - Extend for relationship classification, tier management, conservation context
- Contact (BC 5050) - Extend with relationship tier, patron classification, institutional affiliation

### Enums
- EventStatus - Planning, Open, Active, Completed, Cancelled
- RegistrationStatus - Pending, Confirmed, Waitlisted, Cancelled, Completed
- ProjectStatus - Planning, Active, OnHold, Completed, Cancelled
- FacilityType - Arena, Preserve, Workshop, Classroom, Venue
- InteractionType - Meeting, Call, Scroll, Visit, Event

### Pages
- ExhibitionSetup (Card) - Module configuration
- EventList (List) - Browse events
- EventCard (Card) - Event detail with schedule and registrations
- RegistrationList (List) - Browse registrations
- FacilityList (List) - Browse facilities
- FacilityCard (Card) - Facility detail with bookings
- ResourceBookingCalendar (Page) - Visual booking calendar
- ServiceProjectList (List) - Browse projects
- ServiceProjectCard (Card) - Project detail with milestones and tasks
- EducationalProgramList (List) - Browse programs
- ProgramSessionSchedule (ListPart) - Sessions within a program
- CRMDashboard (Page) - Relationship overview

### Codeunits
- EventManagement - Event lifecycle operations
- RegistrationProcessor - Registration validation and processing
- ResourceBookingManager - Booking with conflict detection
- ProjectManagement - Project lifecycle operations
- ProgramCoordinator - Educational program operations
- CRMManager - Contact and interaction management

## Implementation Sequence

This extension builds on Nimbus Core Foundation and must be built after City Registry, Guild System, and Cultural Commerce systems are complete.

### Build Order
1. **Phase 1 - Core Exhibition Data Model**
   - ExhibitionSetup table and configuration page
   - Enum definitions (EventStatus, RegistrationStatus, ProjectStatus, FacilityType, InteractionType)
   - Contact extension with relationship tier, patron classification, institutional affiliation
   - InteractionLogEntry extension for relationship classification, tier management

2. **Phase 2 - Event & Tournament Management**
   - EventHeader, EventScheduleEntry tables
   - RegistrationEntry table
   - EventManagement, RegistrationProcessor codeunits
   - EventList, EventCard, RegistrationList pages
   - Integration with Nimbus Core City registry for event locations

3. **Phase 3 - Facility & Resource Scheduling**
   - FacilityProfile table (custom data beyond BC Resource/Location)
   - Resource extension for facility bookings, capability flags, conflict detection
   - ResourceBookingManager codeunit
   - FacilityList, FacilityCard, ResourceBookingCalendar pages
   - Integration with Nimbus Core Guild System for staff assignments

4. **Phase 4 - Service Project Management**
   - Job extension for event/conservation context, milestone tracking
   - JobTask extension with task templates, dependencies, approval workflows
   - ProjectMilestone table
   - ProjectManagement codeunit
   - ServiceProjectList, ServiceProjectCard pages

5. **Phase 5 - Educational Program Coordination**
   - ServiceHeader extension for educational programs, curriculum tracking, institutional partnerships
   - ProgramSession, ProgramEnrollment tables
   - ProgramCoordinator codeunit
   - EducationalProgramList, ProgramSessionSchedule pages

6. **Phase 6 - CRM & Multi-Hero Integration**
   - CRMManager codeunit
   - CRMDashboard page
   - ApplicationArea = 'Nubimancy-Arena, Nubimancy-Conservation' for hero-specific features
   - Profile configurations for Rini (tournament focus) vs Weltina (conservation focus)
   - FastTab organization on Event Card, Contact Card, Job Card

### Dependencies Before Starting
- Nimbus Core Phase 1-2 complete (City Registry, Guild System)
- Nimbus Core Cultural Commerce Rules (for event compliance validation)

### Blocks These Extensions
- Rini's Arena Combat System PTE (requires Event Management, Phase 2)
- Rini's Tournament Brackets PTE (requires Event & Registration, Phase 2)
- Rini's Broadcasting Network PTE (requires Event Management, Phase 2)
- Weltina's Creature Care System PTE (requires Service Project Management, Phase 4)
- Weltina's Patron Auction Platform PTE (requires Event & Registration, Phase 2)
- Weltina's Habitat Management PTE (requires Facility & Resource Scheduling, Phase 3)

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 82,000-82,799
- [ ] EventHeader properly references City Code from Core Foundation for event locations
- [ ] RegistrationEntry has proper validation for qualification requirements
- [ ] FacilityProfile extends beyond BC Resource/Location where needed (complex facility data)
- [ ] ProjectMilestone table linked to Job extension (BC 167) for project lifecycle
- [ ] All enum values clearly named (avoid abbreviations)
- [ ] Table relations defined: EventScheduleEntry → EventHeader, ProgramEnrollment → ProgramSession

### Business Logic Quality
- [ ] EventManagement validates event capacity before confirming registrations
- [ ] RegistrationProcessor checks qualification requirements from Core Foundation cultural rules
- [ ] ResourceBookingManager detects scheduling conflicts across multiple facilities
- [ ] ProjectManagement validates milestone dependencies and approval workflows
- [ ] ProgramCoordinator validates instructor assignments against Guild System
- [ ] CRMManager classifies relationships based on interaction history and tier management

### Integration Quality
- [ ] EventHeader uses City Code from Core Foundation (not duplicate city field)
- [ ] Event compliance validation calls CulturalRuleEngine from Core Foundation
- [ ] Job extension (BC 167) used for service projects, not custom project table
- [ ] Resource extension (BC 156) used for facility bookings, not separate facility table
- [ ] ServiceHeader extension (BC 5900) used for educational programs
- [ ] Contact extension (BC 5050) used for relationship management
- [ ] InteractionLogEntry extension (BC 5065) used for communication tracking

### UI Quality
- [ ] ApplicationArea = 'Nubimancy-Arena' for Rini-specific tournament features
- [ ] ApplicationArea = 'Nubimancy-Conservation' for Weltina-specific conservation features
- [ ] ApplicationArea = 'Nubimancy-Core' for shared event management features
- [ ] Rini profile emphasizes tournament brackets, fighter registration, broadcasting
- [ ] Weltina profile emphasizes creature care, patron auctions, habitat management
- [ ] Event Card has "Registration" ListPart with status tracking
- [ ] Facility Card has "Booking Calendar" visual scheduling component
- [ ] Contact Card has "Relationship Management" FastTab with tier, patron classification

### Code Quality
- [ ] ResourceBookingManager handles multi-day event bookings with conflict detection
- [ ] RegistrationProcessor handles group/team registrations with linked participants
- [ ] EventManagement calculates event status lifecycle transitions correctly
- [ ] Error messages reference specific events/facilities ("Event 'Summer Tournament' at Arena 'Valiant Fields' is at capacity")
- [ ] Quality checkpoint integration with conservation/habitat projects documented

### Testing Readiness
- [ ] Test scenarios for event registration with capacity limits
- [ ] Test scenarios for facility booking conflicts (same resource, overlapping times)
- [ ] Test scenarios for qualification validation (fighter tier, creature endangerment status)
- [ ] Sample data: 10+ events (5 arena, 5 conservation), 20+ registrations, 5+ facilities per hero

## Integration Dependency Visualization

```
Nimbus Exhibition (82,000-82,799)
│
├── Depends On: Nimbus Core Foundation
│   ├── City Registry → Used for: Event locations, facility geographic data, cultural context
│   ├── Guild System → Used for: Staff assignments (arena masters, creature handlers), guild certifications
│   ├── Cultural Commerce Rules → Used for: Event compliance validation, restricted activities per realm
│   └── Communication Hub → Used for: Event notifications, participant messaging, institutional partnerships
│
├── Extends BC Native Tables
│   ├── Job (BC 167) → Add: Event/conservation context, milestone tracking, budget tracking
│   ├── JobTask (BC 1001) → Add: Task templates, dependencies, approval workflows
│   ├── Resource (BC 156) → Add: Facility bookings, capability flags, conflict detection
│   ├── ServiceHeader (BC 5900) → Add: Educational programs, curriculum tracking, institutional partnerships
│   ├── InteractionLogEntry (BC 5065) → Add: Relationship classification, tier management, conservation context
│   └── Contact (BC 5050) → Add: Relationship tier, patron classification, institutional affiliation
│
└── Consumed By: Hero PTEs
    ├── Rini's Arena Combat System (60,000-60,799)
    │   └── Uses: EventHeader for tournament events, FacilityProfile for arena configurations
    ├── Rini's Tournament Brackets (61,000-61,799)
    │   └── Uses: RegistrationEntry for participant tracking, EventScheduleEntry for match scheduling
    ├── Rini's Broadcasting Network (66,000-66,799)
    │   └── Uses: EventHeader for broadcast events, EventScheduleEntry for show timing
    ├── Weltina's Creature Care System (67,000-67,799)
    │   └── Uses: Job extension for care projects, ProjectMilestone for health milestones
    ├── Weltina's Patron Auction Platform (68,000-68,799)
    │   └── Uses: EventHeader for auction events, RegistrationEntry for bidder registration
    └── Weltina's Habitat Management (69,000-69,799)
        └── Uses: FacilityProfile for preserve facilities, Resource extension for habitat scheduling
```

## Test Scenarios

### Scenario 1: Event Registration with Capacity Limits
**Given:** Event "Summer Gladiator Tournament" has capacity = 64 participants
**And:** Current registrations = 63 confirmed participants
**When:** User attempts to register 65th participant
**Then:** System confirms registration (within capacity)

**Given:** Same event, current registrations = 64 confirmed participants
**When:** User attempts to register 65th participant
**Then:** System displays error "Event at capacity (64/64). Registration cannot be confirmed."
**And:** System offers "Add to Waitlist" option

### Scenario 2: Facility Booking Conflict Detection
**Given:** Facility "Valiant Arena" has existing booking on 2025-06-15 from 10:00-14:00 for "Morning Melee"
**When:** User attempts to create new booking on 2025-06-15 from 12:00-16:00 for "Afternoon Archery"
**Then:** System blocks booking with error "Valiant Arena has conflict: 'Morning Melee' event scheduled 10:00-14:00"
**And:** System suggests alternative time slots: "Available after 14:00 or before 10:00"

**Given:** Same facility, user books 2025-06-15 from 15:00-18:00
**Then:** System confirms booking (no conflict)

### Scenario 3: Qualification Requirement Validation (Rini's Tournament)
**Given:** Event "Champion's Bracket" has qualification requirement: Fighter Tier >= "Veteran"
**And:** Participant "Novice Fighter A" has Fighter Tier = "Novice"
**When:** User attempts to register Novice Fighter A
**Then:** System blocks registration with error "Champion's Bracket requires Veteran tier or higher. Current tier: Novice."

**Given:** Participant "Veteran Fighter B" has Fighter Tier = "Veteran"
**When:** User registers Veteran Fighter B
**Then:** System confirms registration (qualifications met)

### Scenario 4: Cultural Compliance for Event Activities (Nimbus Core Integration)
**Given:** Event "Beast Fighting Exhibition" in City "Elven Haven" (Realm = Elven Kingdom)
**And:** Elven Kingdom has cultural rule: "Blood sport exhibitions = Prohibited"
**When:** User attempts to create event of type "Blood Sport" in Elven Haven
**Then:** System blocks event creation with error "Blood sport exhibitions are prohibited in Elven Kingdom"
**And:** System suggests: "Review Cultural Commerce Rules or change event location"

**Given:** Event "Educational Creature Demonstration" in same city
**Then:** System allows event creation (compliant activity)

### Scenario 5: Guild Staff Assignment to Event (Nimbus Core Guild Integration)
**Given:** Event "Summer Tournament" requires staff with Guild Certification = "Arena Safety Marshal"
**And:** Guild Member "Safety Officer A" has certification "Arena Safety Marshal"
**When:** EventManagement assigns staff to event
**Then:** System validates guild certification and confirms assignment

**Given:** Guild Member "Novice Staff B" has no arena certifications
**When:** System attempts to assign Novice Staff B to arena event
**Then:** System displays warning "Novice Staff B lacks required Arena Safety Marshal certification"

### Scenario 6: Service Project Milestone Tracking (Weltina's Creature Care)
**Given:** Job "Habitat Restoration - Phoenix Enclosure" has ProjectMilestone = "Thermal Regulation Complete"
**And:** Current milestone status = "In Progress"
**When:** Milestone completion date reached and tasks validated
**Then:** ProjectManagement updates milestone status = "Completed"
**And:** System triggers next milestone "Nesting Area Construction" status = "In Progress"

### Scenario 7: Educational Program Enrollment with Institutional Partnerships
**Given:** ServiceHeader "Youth Conservation Program" has institutional partnership = "Druidic Academy"
**And:** ProgramSession "Introduction to Magical Creatures" scheduled on 2025-07-10
**And:** Contact "Student A" has institutional affiliation = "Druidic Academy"
**When:** User enrolls Student A in session
**Then:** System applies partnership discount (e.g., 20% tuition reduction)
**And:** ProgramEnrollment record created with partnership flag

### Scenario 8: Multi-Hero ApplicationArea Filtering (Rini vs Weltina)
**Given:** User is assigned Profile = "Rini Arena Manager"
**And:** User opens Event Card for "Gladiator Tournament"
**Then:** "Tournament Brackets" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Arena')
**And:** "Broadcasting Schedule" FastTab is visible (ApplicationArea = 'Nubimancy-Arena')
**And:** "Creature Conservation" FastTab is collapsed/hidden (ApplicationArea = 'Nubimancy-Conservation')

**Given:** User is assigned Profile = "Weltina Conservation Coordinator"
**And:** User opens Event Card for "Habitat Restoration Project"
**Then:** "Creature Conservation" FastTab is visible and expanded (ApplicationArea = 'Nubimancy-Conservation')
**And:** "Patron Auction" FastTab is visible (ApplicationArea = 'Nubimancy-Conservation')
**And:** "Tournament Brackets" FastTab is collapsed/hidden (ApplicationArea = 'Nubimancy-Arena')

### Scenario 9: CRM Relationship Tier Management
**Given:** Contact "Wealthy Patron A" has interaction history with 5+ events attended, total donations >= 10,000 gold
**When:** CRMManager calculates relationship tier
**Then:** System assigns tier = "Platinum Patron"
**And:** Patron classification = "Major Benefactor"
**And:** Future event invitations prioritized, early registration access granted

**Given:** Contact "Casual Visitor B" has 1 event attendance, no donations
**Then:** System assigns tier = "Standard"
**And:** Patron classification = "General Public"

## Integration Points

### Depends On
- Nimbus Core: City registry for event locations, guild coordination for staff, cultural rules for event compliance

### Consumed By
- Rini's PTEs: Tournament brackets, fighter progression, broadcasting all extend Exhibition
- Weltina's PTEs: Creature care, patron auctions, habitat management all extend Exhibition
