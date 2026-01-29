# Nimbus Core Foundation - Extension Feature Spec

- **Object Range:** 80,000-80,799
- **Dependencies:** None (foundation layer)
- **Purpose:** Universal foundation for all Nubimancy business operations - cities, guilds, communication, and commerce rules

## Features

### Cities & Trade Registry
- City master data: Code, Name, Realm, Population, Geographic Coordinates, Established Date
- Trade hub and portal gateway indicators per city
- Import/export specializations per city
- Geographic challenge data (floating cities, underground, desert, etc.)
- Trade relationship matrices between cities

### Realm Management
- Realm definitions with geographic and cultural metadata
- Realm-to-city relationships
- Inter-realm political status tracking

### Cultural Affinity & Commerce Rules
- Cultural affinity classification per city/realm
- Per-city trade restrictions and customs
- Cultural business etiquette requirements
- Legal framework for inter-realm commerce
- Prohibited/restricted goods per realm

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

## Objects

### Tables
- GeneralSetup - Nubimancy system configuration
- City - Master registry of all cities (ALREADY EXISTS - ID 80001)
- Realm - Realm definitions with geographic/cultural data
- CultureAffinity - Cultural classification reference
- CommerceRule - Trade restrictions and customs per city/realm
- TradeRelationship - City-to-city trade relationship data
- GeographicChallenge - Geographic difficulty data per location
- Guild - Guild master data
- GuildMember - Guild membership records
- GuildCertification - Certification types and requirements
- CommunicationProtocol - Message protocol definitions
- CommunicationChannel - Available communication channels
- MessageLog - Communication history

### Enums
- CulturalAffinity - Cultural classification values (Maritime, Dwarven, Arcane, Nomadic, Industrial, Druidic, etc.)
- RealmType - Types of realms (Kingdom, Republic, CityState, Independent)
- GeographicChallengeType - Types of geographic difficulties (Floating, Underground, Volcanic, Desert, Mountain, Swamp, Coastal)
- GuildType - Types of guilds (Professional, Craft, Service, Military)
- TradeRelationshipStatus - Status of trade relationships (Active, Suspended, Restricted)

### Pages
- GeneralSetup (Card) - System configuration
- CityList (List) - Browse all cities
- CityCard (Card) - City detail view with trade and geographic data
- RealmList (List) - Browse realms
- RealmCard (Card) - Realm detail with cities
- CommerceRuleList (List) - Browse trade rules
- GuildList (List) - Browse guilds
- GuildCard (Card) - Guild detail with members
- GuildMemberList (ListPart) - Members within a guild
- CommunicationLog (List) - Communication history
- TradeRelationshipMatrix (Page) - City-to-city trade relationships

### Codeunits
- InstallationManagement - App install/upgrade logic
- CulturalRuleEngine - Validate transactions against cultural commerce rules
- CommunicationManager - Send/receive inter-realm messages
- GuildCoordination - Cross-guild operations and lookups

## Integration Points

### Consumed By (All AppSource Apps)
- City registry data used by Supply, Exhibition, Manufacturing for location context
- Guild management used by all apps for staff coordination
- Cultural commerce rules enforced across all business operations
- Communication protocols used for cross-business messaging

### Consumed By (All PTEs)
- Every PTE depends on Core Foundation for city, realm, guild, and cultural data
- PTEs extend Core tables with hero-specific fields via table extensions
