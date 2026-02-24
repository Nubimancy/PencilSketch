# Nubimancy Architecture Reference

**Last Updated:** 2026-02-24
**Status:** Built — production code exists for all 19 extensions
**Purpose:** Factual reference map for agents and developers. Replaces the 2025-09-28 planning document.

---

## Quick Facts

- **19 production extensions** (4 AppSource-style + 15 Hero PTEs)
- **Object range:** 50,000 – 83,799 (33,800 slots)
- **Approximate object counts:** ~195 tables, ~140 pages, ~85 codeunits, ~150 enums, ~55 tableextensions, ~20 pageextensions
- **Integration pattern:** Every extension declares an `IntegrationEvents` codeunit at the top of its ID range (e.g., 80799, 81799) and publishes domain-specific events. Cross-extension subscriptions use numeric codeunit IDs in `[EventSubscriber]` attributes to avoid forced dependency declarations.

---

## Object ID Allocation

| Extension | ID Range | Reserved IntegrationEvents ID |
|---|---|---|
| NimbusCoreFoundation | 80000–80799 | 80799 |
| NimbusSupply | 81000–81799 | 81799 |
| NimbusExhibition | 82000–82799 | 82799 |
| NimbusManufacturing | 83000–83799 | 83799 |
| BranMysticalRoutePlanning | 50000–50799 | 50799 |
| BranArcaneScrollProcessing | 51000–51799 | 51799 |
| BranCaravanFestivalCoordination | 52000–52799 | 52799 |
| RiniDimensionalTournamentBrackets | 53000–53799 | 53799 |
| RiniFighterProgressionAnalytics | 54000–54799 | 54799 |
| RiniMultiRealmSportsBroadcasting | 55000–55799 | 55799 |
| WeltinaAdvancedCreatureCareProtocols | 56000–56799 | 56799 |
| WeltinaPatronAuctionManagement | 57000–57799 | 57799 |
| WeltinaMultiHabitatManagement | 58000–58799 | 58799 |
| DelyraMultiplanarWorkCenters | 59000–59799 | 59799 |
| DelyraEnchantmentRefreshServices | 60000–60799 | 60799 |
| DelyraPortalShopManagement | 61000–61799 | 61799 |
| ThorinDwarvenAleQualityTracking | 62000–62799 | 62799 |
| ThorinTavernNetworkRelationshipManagement | 63000–63799 | 63799 |
| ThorinCommunityEventOrchestration | 64000–64799 | 64799 |
| *(test apps)* | 80800–80999, 81800–81999, … | — |
| *(growth reserve)* | 84000–99999 | — |

---

## Dependency Graph

Formal `app.json` dependencies (types directly referenced across extension boundaries):

```
Business Central (base)
  └── NimbusCoreFoundation
        └── NimbusSupply
              └── BranMysticalRoutePlanning
        └── NimbusExhibition
```

All other extensions cross-integrate via **numeric ID event subscriptions** (no formal app.json dependency required). See the Integration Event Map section for the full wiring.

---

## Extension Inventory

### AppSource-Style Foundation

---

#### NimbusCoreFoundation
**GUID:** `2ed328c3-0c3f-4d51-a8d4-1d8677ed3f49` | **Range:** 80000–80799 | **Deps:** none

**Modules (src/):** Communication, Cultural, Extensions, Geographic, Guild, Hero, Integration, Lunar, Setup, Trade, UI

**Key objects:**
- `GeneralSetup` table/page (80000/80000) — single-row extension config
- `City` table (80001), `CityList`/`CityCard` pages — master location data with climate zone
- `Guild`, `GuildMember`, `GuildCertification`, `GuildMemberCertification` tables (80010–80013)
- `CultureAffinity`, `CommerceRule`, `CulturalTradition` tables (80020–80022)
- `TradeRestriction`, `ComplianceAuditLog`, `RestrictionProfile`, `HeroEthicalRestriction` tables (80030–80033)
- `LunarCycle`, `MoonPhase`, `LunarEvent`, `BusinessImpactAlert`, `IngredientAvailability` tables (80040–80044)
- `TradeRelationship`, `GeographicChallenge`, `CommunicationProtocol`, `HeroDiplomaticStatus` tables (80050–80054)
- `InstallationManagement` codeunit (80060)
- `IntegrationEvents` codeunit (80799) — 30+ published events

**TableExtensions:** CountryRegion, PostCode, Customer, Vendor, Location, City integrations

**Published events (80799):** Trade validation, guild membership, cultural affinity, communication protocol, lunar phase calculation, geographic climate zone, city code validation, installation lifecycle

**Namespaces:** `Nubimancy.CoreFoundation.[Geographic|Guild|Trade|Lunar|Communication|Cultural|Extensions|Hero|Setup|UI]`

---

#### NimbusSupply
**GUID:** `b0e99a70-4c1f-4cce-8ebd-5a384191ddb5` | **Range:** 81000–81799 | **Deps:** NimbusCoreFoundation

**Modules (src/):** Integration, Logistics, Orders, Route, Setup, Warehouse

**Key objects:**
- `RouteHeader` table, `RouteList`/`RouteCard` pages (81010/81011) — route master with origin/destination
- `RouteSegmentList` page (81012), `RouteSegmentDetail` table
- `ShipmentHeader` table (81020), `ShipmentLine` table (81021) — logistics core
- `ShipmentStatus` enum (81003): Planned, InTransit, Delayed, Delivered, Cancelled
- `IntegrationEvents` codeunit (81799)

**Published events (81799):** `OnAfterUpdateShipmentStatus`, `OnAfterAddTrackingEntry`, `OnAfterCalculateRouteTotals`, `OnAfterCalculateRouteCost`, `OnAfterCreateShipmentFromTransfer`, `OnAfterGetZoneUtilization`, `OnAfterAllocateSharedCost`, install/setup lifecycle events

**Namespaces:** `Nubimancy.Supply.[Route|Logistics|Orders|Warehouse|Setup]`

---

#### NimbusExhibition
**GUID:** `2eabad7c-8e84-4267-a87f-ec1074d3b0af` | **Range:** 82000–82799 | **Deps:** NimbusCoreFoundation

**Modules (src/):** CRM, Education, Event, Facility, Integration, Project, Setup

**Published events (82799):** Event/facility/project lifecycle events

**Namespaces:** `Nubimancy.Exhibition.[module]`

---

#### NimbusManufacturing
**GUID:** `5195420b-74d0-45ce-a543-2c8591ad7920` | **Range:** 83000–83799 | **Deps:** none declared

**Modules (src/):** CustomOrder, Integration, Production, Quality, Retail, Setup

**Published events (83799):** Production/order/quality lifecycle events

**Namespaces:** `Nubimancy.Manufacturing.[module]`

---

### Bran's Extensions

---

#### BranMysticalRoutePlanning
**GUID:** `a1c7e3b9-5d42-4f8a-9b6e-2c8d0f4a7e31` | **Range:** 50000–50799 | **Deps:** NimbusCoreFoundation, NimbusSupply

**Modules (src/):** Contested, Geographic, Guard, Integration, Migration, Portal, Route, Rush, Squad, Threat, Tracking, Weather

**Key objects:**
- `CreatureTransportPublisher` codeunit (50024) — calls `CreatureTransportIntegrationEvents.OnLivingCargoShipmentBooked()`
- `CreatureTransportIntegrationEvents` codeunit (50025) — declares `OnLivingCargoShipmentBooked` integration event
- `MigrationAlertSubscriber` codeunit (50004) — subscribes to Weltina's `OnCreatureMigrationUpdated`
- `LivingCargoShipmentSubscriber` codeunit (50041) — subscribes to NimbusSupply (81799) `OnAfterUpdateShipmentStatus`
- `ShipmentLine` tableextension (50040) — adds `LivingCargo` (Boolean) + `SpeciesCode` (Code[20])
- `RouteCard` pageextension (50042) — adds `CreatureMigrationAlertList` + `WeatherObservationFactBox` FactBoxes
- `CreatureMigrationAlertList` page (50012), `WeatherObservationFactBox` page (50037)
- `WeatherObservation` table — fields: `RouteSegmentRouteCode`, `RouteSegmentNo`, `Resolved`
- `CreatureMigrationAlert` table — fields: `RouteCode`, `Acknowledged`
- `IntegrationEvents` codeunit (50799)

**Published events (50025/50799):** `OnLivingCargoShipmentBooked`

**Subscribed events:**
- Weltina `MigrationEventPublisher` → `OnCreatureMigrationUpdated` (creates `CreatureMigrationAlert`)
- NimbusSupply (81799) → `OnAfterUpdateShipmentStatus` (fires living-cargo notification on InTransit)

**Namespaces:** `Nubimancy.MysticalRoute.[Migration|Integration|Weather|Route|…]`

---

#### BranArcaneScrollProcessing
**GUID:** `377fed02-8b99-40dc-920f-6779ee9c917c` | **Range:** 51000–51799 | **Deps:** none declared

**Modules (src/):** Climate, Integration, ScrollOrder, Scrying, Setup

**Key objects:**
- `ClimateCompatibilityEngine`, `PreservationManager`, `ScrollParser`, `ScrollAuthenticator`, `ScryingIntegration` codeunits
- `WardingOrderPublisher` codeunit — publishes warding order events
- `ArcaneScrollEventSubs` codeunit — event subscribers

**Namespaces:** `Nubimancy.ArcaneScroll.[module]`

---

#### BranCaravanFestivalCoordination
**GUID:** `918c7a2e-9ecf-442f-8308-a6ec8948e7ae` | **Range:** 52000–52799 | **Deps:** none declared

**Modules (src/):** Compliance, Consulting, Customs, Insurance, Intelligence, Integration, MarketAnalysis, Opportunity, Profitability

**Key objects:**
- `CityMarketAnalysis` table (52000), `RouteProfitability` table (52020), `CompetitiveIntelligence` table (52031), `TradeOpportunity` table (52030)
- `ReportGenerationEngine` codeunit — references all four tables above by name
- `CustomsProcessingEngine`, `MarketAnalysisEngine`, `OpportunityDetectionEngine` codeunits
- `CargoInsurancePolicy`, `ConsultingEngagement` tables

**Namespaces:** `Nubimancy.CaravanFestival.[module]`

---

### Thorin's Extensions

---

#### ThorinDwarvenAleQualityTracking
**GUID:** `51b011e0-124a-475d-8376-c08f90759b5e` | **Range:** 62000–62799 | **Deps:** none declared

**Modules (src/):** AleType, BarrelTracking, Brewery, Integration, Preservation, Quality, Reenchantment, Setup

**Key objects:**
- `BarrelAsset`, `BarrelEnchantmentRecord`, `PreservationMeasurement` tables
- `QualityCheckpoint`, `BatchQualityRecord`, `BreweryQualityScore` tables
- `ReEnchantmentOrderPublisher` codeunit (62065) — publishes re-enchantment order events
- `ReEnchantmentScheduleEventBridge` codeunit
- `IntegrationEvents` codeunit (62799)

**Published events (62799 / 62065):** Barrel quality, preservation degradation, re-enchantment scheduling events

**Subscribed by:** DelyraEnchantmentRefreshServices (InboundServiceRequestSubscriber binds to 62799)

**Namespaces:** `Nubimancy.DwarvenAle.[module]`

---

#### ThorinTavernNetworkRelationshipManagement
**GUID:** `b9fae4cf-7ee0-4378-9262-9660e5146dc3` | **Range:** 63000–63799 | **Deps:** none declared

**Modules (src/):** AleCuration, AleboundCourier, CaskwardenHub, CrossPTE, DeliverySchedule, Foundation, Integration, LimitedEdition, PartnershipTier, TavernProfile, TavernTapManagement

**Key objects:**
- `TavernAlePreference`, `AleCurationRecommendation`, `CourierPerformanceRecord` tables
- `LimitedEditionAllocation`, `AllocationWaitlist` tables
- `ClienteleAnalysisEngine`, `CourierRouteOptimizer`, `AllocationManager` codeunits

**Namespaces:** `Nubimancy.TavernNetwork.[module]`

---

#### ThorinCommunityEventOrchestration
**GUID:** `7cd7c85f-0c99-4301-a3b0-b57a3c5266ba` | **Range:** 64000–64799 | **Deps:** none declared

**Modules (src/):** Collaboration, Event, Integration, Setup, Transport

**Key objects:**
- `CrossGuildAssignment`, `SharedConvoySchedule`, `SharedLogisticsCostAllocation` tables
- `EventSupplyContract`, `EventSupplyDelivery`, `MultiModalRoutePlan` tables
- `ConvoyCoordinationEngine`, `MultiModalRouteOptimizer` codeunits

**Namespaces:** `Nubimancy.CommunityEvent.[module]`

---

### Rini's Extensions

---

#### RiniDimensionalTournamentBrackets
**GUID:** `34e27c81-9ac6-4c89-9f83-7468d884c202` | **Range:** 53000–53799 | **Deps:** none declared

**Modules (src/):** Arena, Championship, Exhibition, Fighter, Integration, Match, Qualification, Setup, Structure

**Key objects:**
- `ArenaProfile`, `MatchRecord`, `TournamentBracket`, `TournamentTemplate`, `Season` tables
- `QualificationPointLedger`, `EnvironmentalConditionLog`, `ExhibitionMatch`, `ChampionshipAward` tables
- `BracketGenerationEngine`, `MatchResultProcessor`, `EnvironmentalSafetyValidator` codeunits
- `TournamentDataPublisher`, `EnvironmentalMonitorIntegration` codeunits

**Published events:** Tournament lifecycle, environmental hazard events

**Namespaces:** `Nubimancy.Tournament.[module]`

---

#### RiniFighterProgressionAnalytics
**GUID:** `0fb8da66-7fb6-45bc-baa9-ff44d272ef3a` | **Range:** 54000–54799 | **Deps:** none declared

**Modules (src/):** CareerTransition, FighterProfile, HealthInjury, Integration, Mentorship, PerformanceAnalytics, SecurityConsulting, SkillTranslation, TrainingCamps

**Key objects:**
- `CareerTransitionPlan`, `PlacementOpportunity`, `SkillAssessment`, `SkillTranslationRule` tables
- `MentorshipAssignment`, `PerformanceMetric`, `InjuryRecord`, `MedicalClearance` tables
- `TrainingCamp`, `SecurityConsultingEngagement`, `ThreatAssessmentReport` tables
- `SkillTranslationEngine`, `MentorshipMatchingAlgorithm`, `PerformanceNormalizationEngine` codeunits

**Namespaces:** `Nubimancy.FighterProgression.[module]`

---

#### RiniMultiRealmSportsBroadcasting
**GUID:** `07962a81-9ebf-4e4c-b78f-bc02213e5216` | **Range:** 55000–55799 | **Deps:** none declared

**Modules (src/):** Communication, Enums, Integration, Narrative, Portal, Promotion

**Key objects:**
- `BroadcastMessage`, `BroadcastRecipient`, `FanEngagementMetric`, `HallOfFameEntry`, `SeasonNarrative` tables
- `PortalMageService`, `PortalReservation`, `LoyaltyProgram`, `PromotionalCampaign` tables
- `BroadcastDistributionEngine`, `PortalServiceCoordinator`, `TavernNetworkCoordinator` codeunits

**Namespaces:** `Nubimancy.SportsBroadcasting.[module]`

---

### Weltina's Extensions

---

#### WeltinaAdvancedCreatureCareProtocols
**GUID:** `901c98e5-56bf-4b57-bedb-c6b6916eb74a` | **Range:** 56000–56799 | **Deps:** none declared

**Modules (src/):** Breeding, Feeding, Integration, Rehabilitation, Research, Species, Tracking, Veterinary

**Key objects:**
- `SpeciesProfile`, `SpeciesCompatibilityMatrix`, `LifecycleStageDefinition` tables
- `BreedingRecord`, `FeedingRecord`, `CreatureBehavioralLog`, `CreatureHealthLog` tables
- `MedicationRecord`, `VeterinaryRecord`, `RehabilitationCase`, `DischargeAssessment` tables
- `BreedingCompatibilityCalculator`, `CreatureLifecycleEngine`, `HealthRiskAssessor` codeunits

**Namespaces:** `Nubimancy.CreatureCare.[module]`

---

#### WeltinaPatronAuctionManagement
**GUID:** `039bd969-5321-4ad9-a355-17faa68f07b8` | **Range:** 57000–57799 | **Deps:** none declared

**Modules (src/):** Auction, Compliance, Integration, Patronage, Provenance, Reporting, Sustainability

**Key objects:**
- `AuctionEvent`, `AuctionLot`, `AuctionBid` tables
- `ConservationSponsorship`, `PatronagePledge`, `PatronageTier`, `StandingOrder` tables
- `ComponentProvenance`, `HarvestingLog`, `HarvestingQuota` tables
- `ProvenanceAuthPublisher` codeunit (57041) — publishes provenance authentication events
- `IntegrationEvents` codeunit (57799)
- `AuctionSettlementProcessor`, `SustainabilityQuotaEnforcer`, `ProvenanceChainBuilder` codeunits

**Published events (57799 / 57041):** Provenance authentication events

**Subscribed by:** DelyraEnchantmentRefreshServices (ProvenanceAuthSubscriber binds to 57799)

**Namespaces:** `Nubimancy.PatronAuction.[module]`

---

#### WeltinaMultiHabitatManagement
**GUID:** `3fa0b022-5335-4fbe-988f-ba1109d4ac1a` | **Range:** 58000–58799 | **Deps:** none declared

**Modules (src/):** Campaign, Conservation, Consultation, Education, Emergency, Habitat, Intelligence, Integration, Research, Survey, Warden

**Key objects:**
- `HabitatProfile` table, `HabitatConfigurationSetup` page (58001)
- `WardenMission` table (58007), `WardenTerritory`, `WardenPerformanceRecord` tables
- `SubscriptionRenewalEngine` codeunit (58008) — `RunScheduledRenewalScan()` entry point (job-queue-ready)
- `IntelligenceSubscription`, `WeltinaIntelligenceReport`, `SubscriptionRenewalLog` tables
- `MigrationCorridor` table (58032), `MigrationCorridorList` page (58033) — OnInsert/OnModify fire `MigrationEventPublisher`
- `MigrationEventPublisher` codeunit (58004) — publishes `OnCreatureMigrationUpdated`
- `EmergencyAlertNotifier` codeunit (58005) — fires `OnEmergencyAlertDispatched` on EmergencyResponse missions
- `EmergencyAlertDelivery` codeunit (58034) — subscribes to `OnEmergencyAlertDispatched`, delivers `Message()`
- `EmergencyAlertLog` table (58022), `EmergencyResponseProtocol` table (58021)
- `CreatureTransportRequest` table (58023), `CreatureTransportSubscriber` codeunit (58006)
- `IntegrationEvents` codeunit (58799)
- `SubscriptionRenewalList` page (58030) — includes "Create Job Queue Entry" action for codeunit 58008

**Published events (58004 / 58005 / 58799):**
- `OnCreatureMigrationUpdated(SpeciesCode, CorridorFrom, CorridorTo, Severity, MigrationDate, Notes)` — via `MigrationEventPublisher`
- `OnEmergencyAlertDispatched(var EmergencyAlertLog, var EmergencyResponseProtocol, var WardenMission)` — via `EmergencyAlertNotifier`

**Subscribed events:**
- BranMysticalRoutePlanning `CreatureTransportIntegrationEvents` → `OnLivingCargoShipmentBooked` (creates `CreatureTransportRequest`)

**Namespaces:** `Nubimancy.MultiHabitat.[Emergency|Habitat|Warden|Education|Intelligence|…]` and `Weltina.HabitatManagement.[Integration]`

---

### Delyra's Extensions

---

#### DelyraMultiplanarWorkCenters
**GUID:** `46a108f4-1aed-4f00-8170-7e09ad8f1d10` | **Range:** 59000–59799 | **Deps:** none declared

**Modules (src/):** Apprenticeship, Foundation, Integration, Quality, Resources, Scheduling, Sourcing, Stability

**Key objects:**
- `DimensionalWorkCenter`, `TemporalAnchorStatus`, `TemporalSchedule` tables
- `DimensionalQualityTest`, `DimensionalTransitLog`, `MaterialStabilityRecord` tables
- `ApprenticeRegistration`, `ApprenticeProgressionRecord`, `RareMaterialVendor` tables
- `TemporalAnchorSafetyMon`, `DimensionalQualityValidator`, `TemporalScheduleCalculator` codeunits

**Namespaces:** `Nubimancy.MultiplanarWork.[module]`

---

#### DelyraEnchantmentRefreshServices
**GUID:** `fb53db67-ebce-4f0b-b613-16d73528bd12` | **Range:** 60000–60799 | **Deps:** none declared

**Modules (src/):** Authentication, BulkInstitutional, Contract, CoreModel, Degradation, HazardousMaterials, Integration, Material, Process, Provenance

**Key objects:**
- `RefreshOrder`, `RefreshProcessStep`, `RefreshProcessTemplate` tables
- `MaterialPotencyRecord`, `MaterialProvenance`, `ProvenanceAuthRecord` tables
- `BulkOrderHeader`, `BulkOrderLine`, `InstitutionalAccount`, `VolumePricingTier` tables
- `InboundServiceRequest`, `HandlingProtocol`, `FraudReport`, `ExpertWitnessCase` tables
- `ProvenanceAuthSubscriber` codeunit — binds to `WeltinaPatronAuctionManagement` (57799)
- `InboundServiceRequestSubscriber` codeunit — binds to `ThorinDwarvenAleQualityTracking` (62799)
- `HazardousIntegrationEvents` codeunit — additional integration events for hazardous materials
- `DegradationPredictor`, `RefreshProcessEngine`, `AuthRequestWorkflow` codeunits

**Subscribed events:**
- WeltinaPatronAuctionManagement (57799) → provenance auth events (ProvenanceAuthSubscriber)
- ThorinDwarvenAleQualityTracking (62799) → re-enchantment order events (InboundServiceRequestSubscriber)

**Namespaces:** `Nubimancy.EnchantmentRefresh.[module]` / `Delyra.EnchantmentRefresh.[module]`

---

#### DelyraPortalShopManagement
**GUID:** `73a0d05c-5cd3-43fa-8f98-eaa53856ce09` | **Range:** 61000–61799 | **Deps:** none declared

**Modules (src/):** Appointments, Contracts, Customer, Gateway, Integration, Inventory, Optimization, Tours, Transfer

**Key objects:**
- `PortalGateway`, `GatewayMaintenanceLog`, `PortalPickupSchedule` tables
- `CrossLocationReservation`, `LocationDemandProfile`, `PortalTransferOrder` tables
- `DimensionTour`, `TourVisitor`, `ConsultationAppointment`, `PortalMaintenanceContract` tables
- `GatewayStatusMonitor`, `CrossLocationInventorySearch`, `PortalTransferProcessor` codeunits
- `PortalShopEvents`, `PortalShopIntegration` codeunits (additional event publishers)

**Namespaces:** `Nubimancy.PortalShop.[module]`

---

## Cross-Extension Integration Event Map

The following wiring exists in the current codebase. All cross-extension subscriptions use numeric codeunit IDs to avoid requiring formal dependency declarations.

```
NimbusCoreFoundation (80799)
  └─ publishes: trade validation, guild, cultural, lunar, geographic, communication events
  └─ consumed by: NimbusSupply (structural dependency via using)

NimbusSupply (81799)
  └─ publishes: OnAfterUpdateShipmentStatus, OnAfterAddTrackingEntry, route cost/total events
  └─ consumed by:
       BranMysticalRoutePlanning → LivingCargoShipmentSubscriber
         (fires CreatureTransportPublisher.NotifyLivingCargoBooked on InTransit transition)

BranMysticalRoutePlanning
  └─ CreatureTransportIntegrationEvents (50025)
       └─ publishes: OnLivingCargoShipmentBooked
       └─ consumed by:
            WeltinaMultiHabitatManagement → CreatureTransportSubscriber (creates CreatureTransportRequest)

WeltinaMultiHabitatManagement
  └─ MigrationEventPublisher (58004)
       └─ publishes: OnCreatureMigrationUpdated
       └─ consumed by:
            BranMysticalRoutePlanning → MigrationAlertSubscriber (creates CreatureMigrationAlert)
  └─ EmergencyAlertNotifier (58005)
       └─ publishes: OnEmergencyAlertDispatched
       └─ consumed by:
            WeltinaMultiHabitatManagement → EmergencyAlertDelivery (delivers Message())

WeltinaPatronAuctionManagement (57799 / ProvenanceAuthPublisher 57041)
  └─ publishes: provenance authentication events
  └─ consumed by:
       DelyraEnchantmentRefreshServices → ProvenanceAuthSubscriber

ThorinDwarvenAleQualityTracking (62799 / ReEnchantmentOrderPublisher 62065)
  └─ publishes: re-enchantment order events
  └─ consumed by:
       DelyraEnchantmentRefreshServices → InboundServiceRequestSubscriber
```

**Bi-directional loop (living cargo):**
```
NimbusSupply shipment → InTransit
  → BranMysticalRoutePlanning.LivingCargoShipmentSubscriber
    → CreatureTransportPublisher.NotifyLivingCargoBooked()
      → WeltinaMultiHabitatManagement.CreatureTransportSubscriber
        → CreatureTransportRequest record created
```

**Migration hazard flow:**
```
WeltinaMultiHabitatManagement.MigrationCorridor (insert/modify)
  → MigrationEventPublisher.PublishMigrationUpdated()
    → BranMysticalRoutePlanning.MigrationAlertSubscriber
      → CreatureMigrationAlert record created
        → visible in RouteCard FactBox (RouteCard.PageExt 50042)
```

---

## AL Conventions (As Built)

### Object naming
- No vendor prefixes on base objects: `table City`, `page CityList`, not `table "NUB City"`
- No spaces in object names: `WardenMission`, not `"Warden Mission"`
- Fields on base objects: no prefix, camelCase — `field(1; MissionNo.; Code[20])`
- Fields on tableextensions: use extension's ID range as field number — `field(50040; LivingCargo; Boolean)`

### File naming
`ObjectName.ObjectType.al` — `City.Table.al`, `RouteCard.PageExt.al`, `MigrationEventPublisher.Codeunit.al`

### Namespace pattern
`Nubimancy.[ExtensionShortName].[Module]`
- CoreFoundation: `Nubimancy.CoreFoundation.Geographic`
- Supply: `Nubimancy.Supply.Route`
- BranMysticalRoutePlanning: `Nubimancy.MysticalRoute.Migration`
- WeltinaMultiHabitatManagement: `Nubimancy.MultiHabitat.Emergency` (and `Weltina.HabitatManagement.Integration` in some files — slight inconsistency)

### IntegrationEvents codeunit convention
Each extension reserves the top-of-range ID for its central `IntegrationEvents` codeunit (e.g., 80799, 81799). Domain-specific publisher codeunits (e.g., `MigrationEventPublisher`, `ProvenanceAuthPublisher`) are separate objects with their own IDs and declare their own `[IntegrationEvent]` procedures. Subscribers use the numeric ID of whichever codeunit _declares_ the event (not the publisher that _calls_ it).

### ApplicationArea tags
- `'Nubimancy-Core'` — CoreFoundation features
- `'Nubimancy-Logistics'` — Bran (route planning, cargo)
- `'Nubimancy-Distribution'` — Thorin (ale, taverns)
- `'Nubimancy-Events'` — Rini (tournaments, broadcasting)
- `'Nubimancy-Enchantment'` — Delyra (enchantment, portals)
- `'Nubimancy-Conservation'` — Weltina (creature care, habitats)

### Known pre-existing inconsistency
Some WeltinaMultiHabitatManagement files use `Weltina.HabitatManagement.*` namespace instead of `Nubimancy.MultiHabitat.*`. This is a mixed-namespace situation in that extension only.

---

## GUID Pool (38 apps — 19 production + 19 test)

```
2ed328c3-0c3f-4d51-a8d4-1d8677ed3f49  ← NimbusCoreFoundation
b0e99a70-4c1f-4cce-8ebd-5a384191ddb5  ← NimbusSupply
2eabad7c-8e84-4267-a87f-ec1074d3b0af  ← NimbusExhibition
5195420b-74d0-45ce-a543-2c8591ad7920  ← NimbusManufacturing
327b783b-d732-427b-b4f2-842a9058f5a2
377fed02-8b99-40dc-920f-6779ee9c917c  ← BranArcaneScrollProcessing
918c7a2e-9ecf-442f-8308-a6ec8948e7ae  ← BranCaravanFestivalCoordination
34e27c81-9ac6-4c89-9f83-7468d884c202  ← RiniDimensionalTournamentBrackets
0fb8da66-7fb6-45bc-baa9-ff44d272ef3a  ← RiniFighterProgressionAnalytics
07962a81-9ebf-4e4c-b78f-bc02213e5216  ← RiniMultiRealmSportsBroadcasting
901c98e5-56bf-4b57-bedb-c6b6916eb74a  ← WeltinaAdvancedCreatureCareProtocols
039bd969-5321-4ad9-a355-17faa68f07b8  ← WeltinaPatronAuctionManagement
3fa0b022-5335-4fbe-988f-ba1109d4ac1a  ← WeltinaMultiHabitatManagement
46a108f4-1aed-4f00-8170-7e09ad8f1d10  ← DelyraMultiplanarWorkCenters
fb53db67-ebce-4f0b-b613-16d73528bd12  ← DelyraEnchantmentRefreshServices
73a0d05c-5cd3-43fa-8f98-eaa53856ce09  ← DelyraPortalShopManagement
51b011e0-124a-475d-8376-c08f90759b5e  ← ThorinDwarvenAleQualityTracking
b9fae4cf-7ee0-4378-9262-9660e5146dc3  ← ThorinTavernNetworkRelationshipManagement
7cd7c85f-0c99-4301-a3b0-b57a3c5266ba  ← ThorinCommunityEventOrchestration
2231c6a9-be06-423f-a26a-e6f908d66a26
810ae21c-318f-4853-ba63-81dcc549ecc5
0ba77c69-1063-43f4-b073-aec8045a56e0
0785ab22-d9e9-4c25-9925-b5d0b622ec21
d8a76d98-1e91-4c4a-a62e-d40ca194af5a
5a489c36-7238-4fa0-a328-22402be84090
f83165f1-d58e-4bda-b46d-0301f469898a
54b1513d-dcd5-4120-ae86-d43402ecb8d9
86bba180-31da-40fa-8fd7-7c4747f2f063
8fd0ba48-55b3-4539-9033-143783f09efa
d35bbefa-5680-45d7-9a96-197a2e6b04db
d48474a8-bb04-4cd9-931b-a5ed29056a06
1243b2ce-7e2c-4f82-96a0-21b8f004d44f
34252d21-e044-44c5-8adf-27beda33d522
d9e04fbf-c76d-4635-b2a2-374e6891d0f3
b54cfa8d-9b64-4777-9c1e-8ddd0f15f17b
4437dae7-a3d1-4657-9266-df03ffd7abe9
a1a763e4-949f-4bd2-8fcd-5aa7e0cdb9a1
a8559f9d-232d-4325-a62f-2ac0478fb8cf
```

*Note: `a1c7e3b9-5d42-4f8a-9b6e-2c8d0f4a7e31` is the GUID for BranMysticalRoutePlanning per app.json — not present in the original pool above, which was generated pre-build.*

---

*Updated from the original 2025-09-28 planning document. This version reflects the built codebase as of commit 2eae25d.*
