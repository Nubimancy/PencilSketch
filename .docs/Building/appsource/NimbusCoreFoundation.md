# Nimbus Core Foundation - Extension Feature Spec

- **Object Range:** 80,000-80,799
- **Dependencies:** None (foundation layer)
- **Purpose:** Universal foundation for all Nubimancy business operations - cities, guilds, communication, and commerce rules

## Features

### Cities & Trade Registry
- City master data: Code, Name, Realm (Country/Region Code), Population, Geographic Coordinates, Established Date
- **Local climate zone** (optional override of realm's base climate - e.g., coastal vs inland) - defaults down to locations
- Trade hub and portal gateway indicators per city
- Import/export specializations per city
- Geographic challenge data (floating cities, underground, desert, etc.)
- Trade relationship matrices between cities
- **Integration with BC addresses:** City Code field added to Customer, Vendor, Location, Post Code tables links standard BC city text fields to rich City master data

### Realm Management (extends BC Country/Region)
- Realm type classification (Kingdom, Republic, CityState, Independent)
- Geographic and cultural metadata per realm
- **Base climate zone per realm** (Arctic, Temperate, Tropical, Desert, etc.) - defaults down to cities and locations
- Realm-to-city relationships (via Country/Region Code on City table)
- Inter-realm political status tracking

### Cultural Affinity & Commerce Rules
- Cultural affinity classification per city/realm
- Per-city trade restrictions and customs
- Cultural business etiquette requirements
- Legal framework for inter-realm commerce
- Prohibited/restricted goods per realm

### Trade Compliance & Restriction Engine
- Master restriction table with kingdom-specific item category blocking
- Real-time sales order validation and blocking capabilities
- Approval workflows for permit-required items
- Quantity limits and warning-only restriction support
- Heroes' ethical overlay system (5 additional restrictions beyond legal requirements)
- Comprehensive compliance audit trails and reporting
- Cross-kingdom restriction profile management

### Lunar Cycle Tracker
- Dual moon tracking system (Silvara 28-day cycle, Coprus 20-day cycle)
- Conjunction warnings for dual dark moon events (~140-day cycles)
- Seasonal ingredient availability alerts for alchemy operations
- Route danger level adjustments for caravan planning
- Alchemical timing optimization for potion quality enhancement
- Business impact notifications across all hero operations
- Historical cycle data for trend analysis and planning

### Guild Management System
- Guild registrations and certifications
- Guild member tracking with role assignments
- Staff assignments across multiple heroes' businesses
- Cross-guild collaboration tracking
- Guild performance metrics

### Inter-Realm Communication Hub
- Standardized magical communication interfaces
- Cross-business order processing standards
- Message protocol management
- Communication channel tracking

### General Setup & Configuration
- Nubimancy general setup table
- Installation and upgrade management
- Feature toggles and configuration options

### Multi-Hero Page Design Pattern
- **ApplicationArea-based visibility:** Custom ApplicationAreas control hero feature visibility at experience level
  - `ApplicationArea = 'Nubimancy-Core'` - Always visible (cities, realms, guilds)
  - `ApplicationArea = 'Nubimancy-Logistics'` - Bran's caravan/route features
  - `ApplicationArea = 'Nubimancy-Distribution'` - Thorin's tavern/ale features
  - `ApplicationArea = 'Nubimancy-Arena'` - Rini's tournament/fighter features
  - `ApplicationArea = 'Nubimancy-Conservation'` - Weltina's creature/patron features
  - `ApplicationArea = 'Nubimancy-Workshop'` - Delyra's enchantment/portal features
- **FastTab organization:** Each hero's extensions add separate FastTabs to shared BC pages (Customer, Item, Location, etc.)
- **Two-tier filtering approach:**
  1. **ApplicationArea (Experience level):** Controls which hero modules are enabled in the environment
  2. **Profile (User level):** Fine-tunes visibility within enabled modules per user role
- **Demo flexibility:** Can configure different experiences (e.g., "Bran + Thorin Only", "All Heroes", "Core + Logistics")
- **Default collapsed state:** Hero-specific FastTabs start collapsed for users in other roles
- **Naming convention:** FastTabs named by function (e.g., "Tavern Management", "Arena Operations") not by hero name
- **Shared environment support:** All 5 heroes operate in same BC company with experience + role-based UI filtering

**Example: Customer Card FastTab Layout**
- General (BC standard)
- Invoicing (BC standard)
- Payments (BC standard)
- **Tavern Management** (ApplicationArea = 'Nubimancy-Distribution', hidden in non-Thorin profiles)
- **Patron Profile** (ApplicationArea = 'Nubimancy-Conservation', hidden in non-Weltina profiles)
- **City & Cultural Context** (ApplicationArea = 'Nubimancy-Core', visible to all, collapsed by default)

**Example: Item Card FastTab Layout**
- General (BC standard)
- Inventory (BC standard)
- **Ale Classification** (ApplicationArea = 'Nubimancy-Distribution', conditional visibility for beverage items)
- **Enchantment Properties** (ApplicationArea = 'Nubimancy-Workshop', conditional visibility for magical items)
- **Preservation Requirements** (ApplicationArea = 'Nubimancy-Logistics, Nubimancy-Distribution', visible for perishable items)

**Example: Location Card FastTab Layout**
- General (BC standard)
- Warehouse (BC standard)
- **Climate & Geography** (ApplicationArea = 'Nubimancy-Core', visible to all)
- **Arena Details** (ApplicationArea = 'Nubimancy-Arena', conditional visibility for Arena-type locations)
- **Workshop Configuration** (ApplicationArea = 'Nubimancy-Workshop', conditional visibility for Workshop-type locations)
- **Distribution Hub** (ApplicationArea = 'Nubimancy-Distribution', conditional visibility for Hub-type locations)

## Objects

### Tables
- GeneralSetup - Nubimancy system configuration
- City - Master registry of all cities (ALREADY EXISTS - ID 80001)
- CultureAffinity - Cultural classification reference
- CommerceRule - Trade restrictions and customs per city/realm
- TradeRelationship - City-to-city trade relationship data
- GeographicChallenge - Geographic difficulty data per location
- TradeRestriction - Kingdom-specific item category blocking rules
- ComplianceAuditLog - Audit trail for all restriction validations and overrides
- RestrictionProfile - Cross-kingdom restriction profile definitions
- HeroEthicalRestriction - Hero-specific ethical restrictions beyond legal requirements
- LunarCycle - Master lunar cycle calculation and tracking
- MoonPhase - Current and historical moon phase data (Silvara and Coprus)
- LunarEvent - Special astronomical events (conjunctions, eclipses)
- BusinessImpactAlert - Moon-phase related business impact notifications
- IngredientAvailability - Seasonal ingredient availability based on lunar cycles
- Guild - Guild master data (consider using BC Responsibility Center or Dimension as alternative)
- GuildMember - Guild membership records
- GuildCertification - Certification types and requirements
- CommunicationProtocol - Message protocol definitions

### Table Extensions (Using BC Native Tables)
- CountryRegion (BC 9) - Extend for realm definitions with realm type (Kingdom, Republic, CityState, Independent), cultural metadata, political status, geographic data, **base climate zone**
- PostCode (BC 225) - Extend with City Code field linking to custom City master table (auto-fills when post code entered)
- Customer (BC 18) - Extend with City Code field (Code[20]) linking to City table for trade rules, cultural context
- Vendor (BC 23) - Extend with City Code field linking to City table
- Location (BC 14) - Extend with City Code field linking to City table for route planning, geographic data
- InteractionLogEntry (BC 5065) - Extend for message logging with source/destination realm, protocol type, cross-business messaging
- ApprovalEntry (BC 454) - Use BC native approval system for trade restriction permit workflows instead of custom RestrictionApprovalWorkflow table
- ResponsibilityCenter (BC 5714) - Alternative for Guild: Extend Responsibility Center for guild coordination and staff assignments

### Enums
- CulturalAffinity - Cultural classification values (Maritime, Dwarven, Arcane, Nomadic, Industrial, Druidic, etc.)
- RealmType - Types of realms for Country/Region extension (Kingdom, Republic, CityState, Independent)
- ClimateZone - Climate classifications (Arctic, SubArctic, Temperate, Subtropical, Tropical, Arid, Desert, Mediterranean, Coastal)
- GeographicChallengeType - Types of geographic difficulties (Floating, Underground, Volcanic, Desert, Mountain, Swamp, Coastal)
- GuildType - Types of guilds (Professional, Craft, Service, Military)
- TradeRelationshipStatus - Status of trade relationships (Active, Suspended, Restricted)
- RestrictionType - Types of trade restrictions (Prohibited, PermitRequired, QuantityLimited, WarningOnly, EthicalBlock)
- RestrictionSeverity - Severity levels (Critical, High, Medium, Low, Informational)
- MoonType - Moon identifier (Silvara, Coprus)
- CyclePhase - Moon phase values (New, WaxingCrescent, FirstQuarter, WaxingGibbous, Full, WaningGibbous, LastQuarter, WaningCrescent)
- BusinessImpactType - Types of business impacts (RouteDanger, IngredientAvailability, AlchemicalTiming, CreatureBehavior, MagicalPotency)

### Pages
- GeneralSetup (Card) - System configuration
- CityList (List) - Browse all cities
- CityCard (Card) - City detail view with trade and geographic data
- RealmList (List) - Browse realms (extends BC Countries/Regions page with realm-specific fields)
- RealmCard (Card) - Realm detail with cities and cultural metadata (extends BC Country/Region Card)
- CommerceRuleList (List) - Browse trade rules
- TradeRestrictionList (List) - Browse trade restrictions and compliance rules
- TradeRestrictionCard (Card) - Trade restriction detail with approval workflow
- RestrictionProfileList (List) - Cross-kingdom restriction profiles
- ComplianceAuditLog (List) - Compliance audit trail and violation history
- HeroEthicalRestrictions (List) - Hero-specific ethical restrictions
- LunarCycleCalendar (Page) - Current and projected lunar cycles with business impacts
- MoonPhaseView (Page) - Real-time moon phase display (Silvara and Coprus)
- BusinessImpactAlerts (List) - Moon-phase related business impact notifications
- IngredientAvailabilityCalendar (Page) - Seasonal ingredient availability forecast
- GuildList (List) - Browse guilds
- GuildCard (Card) - Guild detail with members
- GuildMemberList (ListPart) - Members within a guild
- CommunicationLog (List) - Communication history
- TradeRelationshipMatrix (Page) - City-to-city trade relationships

### Codeunits
- InstallationManagement - App install/upgrade logic
- CulturalRuleEngine - Validate transactions against cultural commerce rules
- TradeComplianceEngine - Real-time sales order validation against trade restrictions
- RestrictionApprovalMgt - Manage permit approval workflows
- LunarCycleEngine - Calculate lunar cycles and moon phases
- BusinessImpactCalculator - Determine business impacts from astronomical events
- IngredientAvailabilityMgt - Manage seasonal ingredient availability based on lunar cycles
- CommunicationManager - Send/receive inter-realm messages
- GuildCoordination - Cross-guild operations and lookups

## Implementation Sequence

This foundation layer must be built first before any other Nubimancy extensions can function.

### Build Order
1. **Phase 1 - Core Data Model**
   - GeneralSetup table and configuration page
   - Enum definitions (all enums before tables that reference them)
   - CountryRegion extension for realm support with base climate zones
   - City master table with climate zone inheritance
   - PostCode, Customer, Vendor, Location extensions for City Code linking

2. **Phase 2 - Guild & Cultural Systems**
   - Guild tables (or ResponsibilityCenter extensions)
   - GuildMember, GuildCertification tables
   - CultureAffinity, CommerceRule tables
   - CulturalRuleEngine codeunit
   - Guild pages and UI

3. **Phase 3 - Trade Compliance Engine**
   - TradeRestriction, ComplianceAuditLog tables
   - RestrictionProfile, HeroEthicalRestriction tables
   - ApprovalEntry extensions for permit workflows
   - TradeComplianceEngine, RestrictionApprovalMgt codeunits
   - Compliance pages and audit log UI

4. **Phase 4 - Lunar Cycle System**
   - LunarCycle, MoonPhase tables
   - LunarEvent, BusinessImpactAlert tables
   - IngredientAvailability table
   - LunarCycleEngine, BusinessImpactCalculator codeunits
   - Lunar calendar and business impact pages

5. **Phase 5 - Communication & Trade Relationships**
   - TradeRelationship, GeographicChallenge tables
   - InteractionLogEntry extensions
   - CommunicationProtocol table
   - CommunicationManager codeunit
   - Communication log and trade matrix pages

6. **Phase 6 - Multi-Hero UI Pattern Implementation**
   - ApplicationArea definitions in app.json
   - Profile configurations for each hero role
   - FastTab organization on shared BC pages (Customer, Item, Location)
   - Conditional visibility logic based on data type

### Dependencies for Other Extensions
- **Nimbus Supply, Exhibition, Manufacturing:** Must wait for City registry, Guild system (Phase 1-2)
- **All Hero PTEs:** Must wait for complete Core Foundation (all phases)
- **Trade Compliance Features:** All apps extending sales/purchase validation must wait for Phase 3
- **Lunar-Dependent Features:** Bran's routes, Thorin's brewing, Weltina's creatures must wait for Phase 4

## Quality Checklist

### Data Model Quality
- [ ] All custom tables use object range 80,000-80,799
- [ ] All table extensions use BC native tables where possible (CountryRegion, Customer, Vendor, Location, PostCode)
- [ ] Field naming follows BC conventions (PascalCase, no abbreviations)
- [ ] All fields have meaningful captions and tooltips
- [ ] DataClassification set appropriately (CustomerContent for business data)
- [ ] Primary keys use Code[20] for master data lookups
- [ ] Table relations defined for all foreign key fields
- [ ] Field groups defined for dropdown lists (DropDown field group)

### Business Logic Quality
- [ ] All validation logic in table OnValidate triggers, not in pages
- [ ] Error messages are clear and actionable (use Error() with FieldCaption())
- [ ] Codeunits use single responsibility principle (one engine per feature)
- [ ] No hard-coded values (use setup tables or enums)
- [ ] Climate inheritance logic: Realm → City → Location with proper defaulting
- [ ] City Code auto-fill from PostCode implemented correctly

### Integration Quality
- [ ] ApprovalEntry (BC 454) used for permit workflows, not custom approval tables
- [ ] ResponsibilityCenter (BC 5714) evaluated as alternative to custom Guild table
- [ ] InteractionLogEntry (BC 5065) extended for communication logging
- [ ] All cross-app dependencies clearly documented in Integration Points section

### UI Quality
- [ ] ApplicationArea defined in app.json for 'Nubimancy-Core'
- [ ] FastTabs organized by function, not by technical structure
- [ ] Conditional visibility implemented where data type determines relevance
- [ ] Profiles configured for different hero roles
- [ ] List pages have appropriate filters and default sorting
- [ ] Card pages use FastTabs, not Groups within single Content area
- [ ] FactBoxes used for related information (guild members, trade restrictions)

### Code Quality
- [ ] Inline code comments explain WHY, not WHAT
- [ ] Complex calculations documented with examples
- [ ] Teaching notes added for non-obvious BC patterns (e.g., climate inheritance)
- [ ] No magic numbers (use named constants)
- [ ] Consistent error handling patterns across all codeunits

### Testing Readiness
- [ ] Test scenarios defined for each major feature (see below)
- [ ] Sample data creation scripts planned for demo dataset
- [ ] Lunar cycle calculations testable with known date inputs
- [ ] Trade restriction validation testable with sample items and kingdoms

## Integration Dependency Visualization

```
Nimbus Core Foundation (80,000-80,799)
├── City Registry
│   ├── Used by: Supply (location planning), Exhibition (event locations), Manufacturing (retail locations)
│   └── Provides: City master data with climate zones, trade hub indicators, geographic coordinates
├── Realm Management (extends BC Country/Region)
│   ├── Used by: All extensions for regional context
│   └── Provides: Base climate zones, cultural metadata, political status
├── Guild System
│   ├── Used by: All hero PTEs for staff coordination
│   └── Provides: Guild member tracking, certification management, cross-guild collaboration
├── Cultural Commerce Rules
│   ├── Used by: Supply (route validation), Exhibition (event compliance), Manufacturing (location-specific rules)
│   └── Provides: Trade restrictions, business etiquette requirements, legal frameworks
├── Trade Compliance Engine
│   ├── Used by: All sales/purchase order processing across all extensions
│   └── Provides: Real-time order validation, approval workflows, audit trails, hero ethical overlays
├── Lunar Cycle Tracker
│   ├── Used by: Bran (route danger), Thorin (brewing timing), Weltina (creature behavior), Delyra (enchantment quality)
│   └── Provides: Moon phase data, conjunction warnings, ingredient availability alerts, business impact notifications
└── Communication Hub
    ├── Used by: All extensions for cross-business messaging
    └── Provides: Message protocols, communication logging, order processing standards

Dependent Extensions (Build After Core Foundation):
├── Nimbus Supply (81,000-81,799)
│   └── Requires: City Registry, Cultural Rules (Phase 1-2)
├── Nimbus Exhibition (82,000-82,799)
│   └── Requires: City Registry, Guild System, Cultural Rules (Phase 1-2)
├── Nimbus Manufacturing (83,000-83,799)
│   └── Requires: City Registry, Guild System (Phase 1-2)
└── All Hero PTEs (50,000-69,999)
    └── Requires: Complete Core Foundation (all phases)
```

## Test Scenarios

### Scenario 1: City and Realm Climate Inheritance
**Given:** Realm "Frozen North" has base climate = Arctic
**And:** City "Frostholm" in Frozen North has no local climate override
**And:** Location "Warehouse A" in Frostholm has no facility climate override
**When:** User queries climate zone for Warehouse A
**Then:** System returns Arctic (inherited from Realm through City)

**Given:** Same setup as above
**And:** City "Geothermal Springs" in Frozen North has local climate override = Temperate
**When:** User queries climate zone for locations in Geothermal Springs
**Then:** System returns Temperate (City override takes precedence over Realm)

### Scenario 2: City Code Linking from Post Code
**Given:** PostCode "12345" exists with City = "Stormhaven", City Code = "STORM"
**And:** User creates new Customer
**When:** User enters Post Code = "12345"
**Then:** System auto-fills City field = "Stormhaven" and City Code field = "STORM"

**Given:** User enters City Code = "STORM" on Customer
**Then:** System validates City Code exists and fills City text field = "Stormhaven"

### Scenario 3: Trade Restriction Real-Time Validation
**Given:** Kingdom "Elven Realm" has restriction: Item Category "Necromantic Items" = Prohibited
**And:** Item "Bone Staff" has Item Category = "Necromantic Items"
**When:** User creates Sales Order for Customer in Elven Realm with Item = "Bone Staff"
**Then:** System blocks order creation with error "Necromantic Items are prohibited in Elven Realm"

**Given:** Same restriction, RestrictionType = PermitRequired (not Prohibited)
**When:** User creates same Sales Order
**Then:** System allows order creation but sets status = "Pending Approval", creates ApprovalEntry

### Scenario 4: Hero Ethical Restriction Overlay
**Given:** Bran has ethical restriction: Item Category "Endangered Creature Parts" = Prohibited (beyond legal requirements)
**And:** Kingdom "Desert Realm" has no legal restriction on this category
**And:** User is operating in Bran's company context
**When:** User attempts to create Sales Order for "Rare Feather" (Endangered Creature Parts) to Desert Realm
**Then:** System blocks order with error "Bran's ethical standards prohibit trade in Endangered Creature Parts"

### Scenario 5: Lunar Cycle Conjunction Warning
**Given:** Today is 2025-01-15
**And:** Silvara (28-day cycle) will be new moon on 2025-02-10
**And:** Coprus (20-day cycle) will be new moon on 2025-02-12
**When:** System calculates upcoming lunar events
**Then:** System creates BusinessImpactAlert: "Dual dark moon conjunction approaching Feb 10-12, 2025"
**And:** Alert type = RouteDanger, Severity = High
**And:** Alert visible to Bran's Mystical Route Planning users

### Scenario 6: Multi-Hero ApplicationArea Filtering
**Given:** BC environment has all 5 hero applications installed
**And:** User is assigned Profile = "Thorin Distribution Manager"
**And:** User opens Customer Card
**Then:** Tavern Management FastTab is visible (ApplicationArea = 'Nubimancy-Distribution')
**And:** Patron Profile FastTab is collapsed/hidden (ApplicationArea = 'Nubimancy-Conservation')
**And:** City & Cultural Context FastTab is visible but collapsed (ApplicationArea = 'Nubimancy-Core')

### Scenario 7: Guild Cross-Business Coordination
**Given:** Guild "Courier's League" has members assigned to both Bran's Caravans and Thorin's Alebound Couriers
**And:** Guild Member "Swift Runner" has certifications in both HazardousRoute (Bran) and PremiumService (Thorin)
**When:** User queries available couriers for a joint Bran-Thorin delivery
**Then:** System returns Swift Runner with both capability flags
**And:** System shows guild-based coordination data (shared training, cross-business availability)

### Scenario 8: Ingredient Availability Based on Lunar Cycle
**Given:** Ingredient "Moonpetal Blossom" has availability tied to Silvara full moon phase
**And:** Current Silvara phase = Full Moon
**When:** System runs ingredient availability check
**Then:** IngredientAvailability record shows "Moonpetal Blossom" = Available
**And:** BusinessImpactAlert created for Delyra's Enchantment Services: "Moonpetal Blossom optimal harvest window: next 3 days"

**Given:** Same ingredient, Silvara phase = New Moon
**Then:** IngredientAvailability shows "Moonpetal Blossom" = Unavailable
**And:** Enchantment recipes requiring this ingredient show warning

## Integration Points

### Consumed By (All AppSource Apps)
- City registry data used by Supply, Exhibition, Manufacturing for location context
- Guild management used by all apps for staff coordination
- Cultural commerce rules enforced across all business operations
- Communication protocols used for cross-business messaging

### Consumed By (All PTEs)
- Every PTE depends on Core Foundation for city, realm, guild, and cultural data
- PTEs extend Core tables with hero-specific fields via table extensions
