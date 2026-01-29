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
- EventHeader - Event master data
- EventScheduleEntry - Scheduled time slots within events
- RegistrationEntry - Participant registrations
- FacilityProfile - Facility definitions
- ResourceBooking - Resource/facility reservations
- ServiceProject - Project master data
- ProjectMilestone - Project milestones
- ProjectTask - Individual tasks within projects
- EducationalProgram - Program definitions
- ProgramSession - Scheduled sessions
- ProgramEnrollment - Participant enrollment records
- ContactInteraction - CRM interaction logging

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

## Integration Points

### Depends On
- Nimbus Core: City registry for event locations, guild coordination for staff, cultural rules for event compliance

### Consumed By
- Rini's PTEs: Tournament brackets, fighter progression, broadcasting all extend Exhibition
- Weltina's PTEs: Creature care, patron auctions, habitat management all extend Exhibition
