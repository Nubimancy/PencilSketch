# Nubimancy Architecture Reference

**Last Updated:** 2026-02-26
**Status:** Built — production code exists for all 19 extensions
**Purpose:** Factual reference map for agents and developers. Reflects the full 4-layer dependency infrastructure as implemented.

---

## Dependency Architecture

```mermaid
flowchart TD
    BC[Business Central — Foundation Layer]

    NC[Nimbus Core Foundation<br/>Cities · Guilds · Communication · Commerce Rules]
    NS[Nimbus Supply<br/>Logistics & Distribution]
    NE[Nimbus Exhibition<br/>Events & Services]
    NM[Nimbus Manufacturing<br/>Production & Retail]

    Bran1[BranMysticalRoutePlanning]
    Bran2[BranArcaneScrollProcessing]
    Bran3[BranCaravanFestivalCoordination]
    Rini1[RiniDimensionalTournamentBrackets]
    Rini2[RiniFighterProgressionAnalytics]
    Rini3[RiniMultiRealmSportsBroadcasting]
    Welt1[WeltinaAdvancedCreatureCareProtocols]
    Welt2[WeltinaPatronAuctionManagement]
    Welt3[WeltinaMultiHabitatManagement]
    Dely1[DelyraMultiplanarWorkCenters]
    Dely2[DelyraEnchantmentRefreshServices]
    Dely3[DelyraPortalShopManagement]
    Thor1[ThorinDwarvenAleQualityTracking]
    Thor2[ThorinTavernNetworkRelationshipManagement]
    Thor3[ThorinCommunityEventOrchestration]

    BC --> NC
    NC --> NS
    NC --> NE
    NC --> NM

    NS --> Bran1
    NS --> Bran2
    NS --> Bran3
    NS --> Thor1
    NS --> Thor2
    NS --> Thor3

    NE --> Rini1
    NE --> Rini2
    NE --> Rini3
    NE --> Welt1
    NE --> Welt2
    NE --> Welt3

    NM --> Dely1
    NM --> Dely2
    NM --> Dely3

    Dely2 -.->|numeric sub 57799| Welt2
    Dely2 -.->|numeric sub 62799| Thor1
    Dely2 -.->|numeric sub 51006| Bran2

    classDef foundation fill:#e1f5fe,stroke:#01579b,stroke-width:3px
    classDef core fill:#f3e5f5,stroke:#4a148c,stroke-width:3px
    classDef appsource fill:#e8f5e8,stroke:#1b5e20,stroke-width:3px
    classDef bran fill:#fff3e0,stroke:#e65100,stroke-width:2px
    classDef rini fill:#fce4ec,stroke:#880e4f,stroke-width:2px
    classDef weltina fill:#e8f5e8,stroke:#2e7d32,stroke-width:2px
    classDef delyra fill:#ede7f6,stroke:#4527a0,stroke-width:2px
    classDef thorin fill:#fff8e1,stroke:#f57f17,stroke-width:2px

    class BC foundation
    class NC core
    class NS,NE,NM appsource
    class Bran1,Bran2,Bran3 bran
    class Rini1,Rini2,Rini3 rini
    class Welt1,Welt2,Welt3 weltina
    class Dely1,Dely2,Dely3 delyra
    class Thor1,Thor2,Thor3 thorin
```

**Solid arrows** = formal `app.json` dependency (compile-time).
**Dashed arrows** = numeric-ID event subscriptions (runtime loose coupling, no dep required).
**Bran↔Weltina bidirectional integration** routes through `CrossHeroRelayEvents` (80061) in NimbusCoreFoundation — both already depend on Core so no peer dep is needed.

---

## Quick Facts

- **19 production extensions** (4 AppSource-style + 15 Hero PTEs)
- **Object range:** 50,000 – 83,799 (33,800 slots)
- **Dependency patterns in use:**
  - **A — TableExtension/PageExtension:** Hero PTEs extend Nimbus AppSource tables to prove the dep is real
  - **B — EnumExtension:** Hero PTEs extend Nimbus extensible enums with domain-specific values
  - **C — Lower-layer relay:** `CrossHeroRelayEvents` (80061, CoreFoundation) relays the Bran↔Weltina bidirectional events, avoiding illegal peer deps
  - **D — Interface + Enum DI:** Nimbus apps define an interface + extensible enum; hero PTEs inject implementations; Nimbus fans out at runtime without knowing about PTEs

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
- `CrossHeroRelayEvents` codeunit (80061) — **Pattern C relay** for Bran↔Weltina bidirectional integration; declares `OnCreatureTransportNotified` and `OnCreatureMigrationHazardAlerted`
- `IntegrationEvents` codeunit (80799) — 30+ published events

**TableExtensions:** CountryRegion, PostCode, Customer, Vendor, Location, City integrations

**Published events (80799):** Trade validation, guild membership, cultural affinity, communication protocol, lunar phase calculation, geographic climate zone, city code validation, installation lifecycle

**Published events (80061 — CrossHeroRelayEvents):**
- `OnCreatureTransportNotified(ShipmentNo, SpeciesCode, Quantity, OriginLocationCode, DestinationLocationCode, ExpectedArrival)` — fired by Bran, subscribed by Weltina
- `OnCreatureMigrationHazardAlerted(SpeciesCode, CorridorFrom, CorridorTo, Severity, MigrationDate, Notes)` — fired by Weltina, subscribed by Bran

**Namespaces:** `Nubimancy.CoreFoundation.[Geographic|Guild|Trade|Lunar|Communication|Cultural|Extensions|Hero|Setup|UI|Integration]`

---

#### NimbusSupply
**GUID:** `b0e99a70-4c1f-4cce-8ebd-5a384191ddb5` | **Range:** 81000–81799 | **Deps:** NimbusCoreFoundation

**Modules (src/):** Integration, Logistics, Orders, Route, Setup, Warehouse

**Key objects:**
- `RouteHeader` table, `RouteList`/`RouteCard` pages (81010/81011) — route master with origin/destination
- `RouteSegmentList` page (81012), `RouteSegmentDetail` table
- `ShipmentHeader` table (81020), `ShipmentLine` table (81021) — logistics core
- `ShipmentStatus` enum (81003): Planned, InTransit, Delayed, Delivered, Cancelled — `Extensible = true`
- `ShippingCostCalculator` codeunit (81020) — fans out through all `CargoSpecialHandler` implementations
- `ICargoSpecialHandler` interface — `ValidateCargo(var ShipmentLine): Boolean` + `GetHandlerName(): Text[50]`
- `CargoSpecialHandler` enum (81070) — `Extensible = true`, `implements ICargoSpecialHandler`; base value `Standard` → `StandardCargoHandler`
- `StandardCargoHandler` codeunit (81068) — pass-through default implementation
- `IntegrationEvents` codeunit (81799)

**Published events (81799):** `OnAfterUpdateShipmentStatus`, `OnAfterAddTrackingEntry`, `OnAfterCalculateRouteTotals`, `OnAfterCalculateRouteCost`, `OnAfterCreateShipmentFromTransfer`, `OnAfterGetZoneUtilization`, `OnAfterAllocateSharedCost`, install/setup lifecycle events

**Pattern D extensions:** `CargoSpecialHandler` enum is extended by BranMysticalRoutePlanning (LivingCargo/50070) and ThorinDwarvenAleQualityTracking (EnchantedBarrel/62070).

**Namespaces:** `Nubimancy.Supply.[Route|Logistics|Orders|Warehouse|Setup]`

---

#### NimbusExhibition
**GUID:** `2eabad7c-8e84-4267-a87f-ec1074d3b0af` | **Range:** 82000–82799 | **Deps:** NimbusCoreFoundation

**Modules (src/):** CRM, Education, Event, Facility, Integration, Project, Setup

**Key objects:**
- `EventHeader` table, `EventStatus` enum (82000) — `Extensible = true`
- `RegistrationEntry` table, `RegistrationStatus` enum — `Extensible = true`
- `FacilityProfile` table, `FacilityType` enum — `Extensible = true`
- `ProgramSession` table, `ExhibitionEventType` enum — `Extensible = true`
- `RegistrationProcessor` codeunit (82011) — fans out through all `RegistrationValidator` implementations
- `IEventRegistrationValidator` interface — `ValidateRegistration(var RegistrationEntry): Boolean` + `GetValidatorName(): Text[50]`
- `RegistrationValidator` enum (82070) — `Extensible = true`, `implements IEventRegistrationValidator`; base value `Standard` → `StandardRegistrationValidator`
- `StandardRegistrationValidator` codeunit (82068) — pass-through default implementation

**Published events (82799):** Event/facility/project lifecycle events

**Pattern D extensions:** `RegistrationValidator` enum is extended by RiniDimensionalTournamentBrackets (TournamentQualification/53070) and WeltinaPatronAuctionManagement (PatronCreatureSafety/57070).

**Namespaces:** `Nubimancy.Exhibition.[module]`

---

#### NimbusManufacturing
**GUID:** `5195420b-74d0-45ce-a543-2c8591ad7920` | **Range:** 83000–83799 | **Deps:** NimbusCoreFoundation

**Modules (src/):** CustomOrder, Integration, Production, Quality, Retail, Setup

**Key objects:**
- `CustomOrder` table, `CustomOrderSpecification` table — core manufacturing models
- `QualityCheckpoint` table, `QualityCheckType` enum (83030) — `Extensible = true`
- `CustomOrderProcessor` codeunit (83040) — fans out through all `CustomOrderProcessorStrategy` implementations in `ApproveOrder`
- `ICustomOrderProcessor` interface — `ProcessOrder(var CustomOrder): Boolean` + `GetProcessorName(): Text[50]`
- `CustomOrderProcessorStrategy` enum (83070) — `Extensible = true`, `implements ICustomOrderProcessor`; base value `Standard` → `StandardOrderProcessor`
- `StandardOrderProcessor` codeunit (83068) — pass-through default implementation
- `Guild.TableExt` (83010) — extends NimbusCoreFoundation `Guild` with `ManufacturingCertificationRequired` (Boolean) and `WorkshopType` (Code[20])

**Published events (83799):** Production/order/quality lifecycle events

**Pattern D extensions:** `CustomOrderProcessorStrategy` enum is extended by DelyraMultiplanarWorkCenters (DimensionalStability/59070), DelyraEnchantmentRefreshServices (EnchantmentRefresh/60070), and DelyraPortalShopManagement (PortalDelivery/61070).

**Namespaces:** `Nubimancy.Manufacturing.[module]`

---

### Bran's Extensions

---

#### BranMysticalRoutePlanning
**GUID:** `a1c7e3b9-5d42-4f8a-9b6e-2c8d0f4a7e31` | **Range:** 50000–50799 | **Deps:** NimbusCoreFoundation, NimbusSupply

**Modules (src/):** Contested, Geographic, Guard, Integration, Migration, Portal, Route, Rush, Squad, Threat, Tracking, Weather

**Key objects:**
- `CreatureTransportPublisher` codeunit (50024) — calls `CrossHeroRelayEvents.OnCreatureTransportNotified()` (Pattern C)
- `CreatureTransportIntegrationEvents` codeunit (50025) — **Obsolete**; events moved to `CrossHeroRelayEvents` in Core
- `MigrationAlertSubscriber` codeunit (50004) — subscribes to `Codeunit::CrossHeroRelayEvents` `OnCreatureMigrationHazardAlerted` (Pattern C)
- `LivingCargoShipmentSubscriber` codeunit (50041) — subscribes to NimbusSupply (81799) `OnAfterUpdateShipmentStatus` via numeric ID
- `ShipmentLine` tableextension (50040) — adds `LivingCargo` (Boolean) + `SpeciesCode` (Code[20])
- `RouteCard` pageextension (50042) — adds `CreatureMigrationAlertList` + `WeatherObservationFactBox` FactBoxes
- `GeographicChallengeType` enumextension (50005) — adds `LivingCargoHazard`, `MigrationCorridor`, `PortalInstability` (Pattern B)
- `CargoSpecialHandler` enumextension (50070) — value `LivingCargo` → `LivingCargoHandler` (Pattern D)
- `LivingCargoHandler` codeunit (50071) — errors if `SpeciesCode` empty when `LivingCargo = true`
- `IntegrationEvents` codeunit (50799)

**Published events:** `CrossHeroRelayEvents.OnCreatureTransportNotified` (via 80061)

**Subscribed events:**
- `CrossHeroRelayEvents` (80061) → `OnCreatureMigrationHazardAlerted` (creates `CreatureMigrationAlert`)
- NimbusSupply (81799) → `OnAfterUpdateShipmentStatus` (fires living-cargo notification on InTransit)

**Namespaces:** `Nubimancy.MysticalRoute.[Migration|Integration|Weather|Route|…]`

---

#### BranArcaneScrollProcessing
**GUID:** `377fed02-8b99-40dc-920f-6779ee9c917c` | **Range:** 51000–51799 | **Deps:** NimbusCoreFoundation, NimbusSupply

**Modules (src/):** Climate, Integration, ScrollOrder, Scrying, Setup

**Key objects:**
- `ClimateCompatibilityEngine`, `PreservationManager`, `ScrollParser`, `ScrollAuthenticator`, `ScryingIntegration` codeunits
- `WardingOrderPublisher` codeunit — publishes warding order events
- `ArcaneScrollEventSubs` codeunit — event subscribers
- `ShipmentHeader` tableextension (51040) — adds `ScrollPreservationRequired`, `ScrollType`, `ClimateCompatibilityChecked` (Pattern A)
- `RouteDifficultyLevel` enumextension (51001) — adds `ArcaneInterference` (Pattern B)

**Published events (51006):** `OnHazardousCargoShipmentConfirmed` — subscribed by DelyraEnchantmentRefreshServices via numeric ID

**Namespaces:** `Nubimancy.ArcaneScroll.[module]`

---

#### BranCaravanFestivalCoordination
**GUID:** `918c7a2e-9ecf-442f-8308-a6ec8948e7ae` | **Range:** 52000–52799 | **Deps:** NimbusCoreFoundation, NimbusSupply

**Modules (src/):** Compliance, Consulting, Customs, Insurance, Intelligence, Integration, MarketAnalysis, Opportunity, Profitability

**Key objects:**
- `CityMarketAnalysis` table (52000), `RouteProfitability` table (52020), `CompetitiveIntelligence` table (52031), `TradeOpportunity` table (52030)
- `ReportGenerationEngine`, `CustomsProcessingEngine`, `MarketAnalysisEngine`, `OpportunityDetectionEngine` codeunits
- `RouteHeader` tableextension (52040) — adds `FestivalCode`, `FestivalRouteEnabled`, `MerchantNetworkSize` (Pattern A)
- `City` tableextension (52043) — adds `MarketActivityLevel`, `PeakSeasonStart`, `PeakSeasonEnd` (Pattern A, via Core dep)
- `TransportMode` enumextension (52002) — adds `FestivalCaravan` (Pattern B)

**Namespaces:** `Nubimancy.CaravanFestival.[module]`

---

### Thorin's Extensions

---

#### ThorinDwarvenAleQualityTracking
**GUID:** `51b011e0-124a-475d-8376-c08f90759b5e` | **Range:** 62000–62799 | **Deps:** NimbusCoreFoundation, NimbusSupply

**Modules (src/):** AleType, BarrelTracking, Brewery, Integration, Preservation, Quality, Reenchantment, Setup

**Key objects:**
- `BarrelAsset`, `BarrelEnchantmentRecord`, `PreservationMeasurement` tables
- `QualityCheckpoint`, `BatchQualityRecord`, `BreweryQualityScore` tables
- `ReEnchantmentOrderPublisher` codeunit (62065) — publishes re-enchantment order events
- `ShipmentLine` tableextension (62040) — adds `AleGrade`, `PreservationExpiryDate`, `OptimalDeliveryWindowEnd` (Pattern A)
- `WarehouseZone` tableextension (62043) — adds `TemperatureZoneCode`, `PreservationEnchantmentActive`, `MaxAleStackHeight` (Pattern A)
- `ShipmentStatus` enumextension (62003) — adds `PreservationAlert`, `TemperatureBreached` (Pattern B)
- `CargoSpecialHandler` enumextension (62070) — value `EnchantedBarrel` → `AlePreservationHandler` (Pattern D)
- `AlePreservationHandler` codeunit (62071) — warns if `PreservationExpiryDate` < `OptimalDeliveryWindowEnd`
- `IntegrationEvents` codeunit (62799)

**Published events (62799 / 62065):** Barrel quality, preservation degradation, re-enchantment scheduling events

**Subscribed by:** DelyraEnchantmentRefreshServices (InboundServiceRequestSubscriber binds to 62799)

**Namespaces:** `Nubimancy.DwarvenAle.[module]`

---

#### ThorinTavernNetworkRelationshipManagement
**GUID:** `b9fae4cf-7ee0-4378-9262-9660e5146dc3` | **Range:** 63000–63799 | **Deps:** NimbusCoreFoundation, NimbusSupply

**Modules (src/):** AleCuration, AleboundCourier, CaskwardenHub, CrossPTE, DeliverySchedule, Foundation, Integration, LimitedEdition, PartnershipTier, TavernProfile, TavernTapManagement

**Key objects:**
- `TavernAlePreference`, `AleCurationRecommendation`, `CourierPerformanceRecord` tables
- `LimitedEditionAllocation`, `AllocationWaitlist` tables
- `ClienteleAnalysisEngine`, `CourierRouteOptimizer`, `AllocationManager` codeunits
- `RouteHeader` tableextension (63040) — adds `CaskwardenHubCode`, `TavernNetworkCode`, `PreservationRouteOptimized` (Pattern A)
- `City` tableextension (63043) — adds `TavernDensity`, `AleMarketTier` (Pattern A, via Core dep)
- `LocationType` enumextension (63001) — adds `CaskwardenHub`, `TavernDistributionPoint` (Pattern B)

**Namespaces:** `Nubimancy.TavernNetwork.[module]`

---

#### ThorinCommunityEventOrchestration
**GUID:** `7cd7c85f-0c99-4301-a3b0-b57a3c5266ba` | **Range:** 64000–64799 | **Deps:** NimbusCoreFoundation, NimbusSupply

**Modules (src/):** Collaboration, Event, Integration, Setup, Transport

**Key objects:**
- `CrossGuildAssignment`, `SharedConvoySchedule`, `SharedLogisticsCostAllocation` tables
- `EventSupplyContract`, `EventSupplyDelivery`, `MultiModalRoutePlan` tables
- `ConvoyCoordinationEngine`, `MultiModalRouteOptimizer` codeunits
- `RouteHeader` tableextension (64040) — adds `EventCode`, `SharedConvoyEnabled`, `CrossGuildCoordinated`, `CollaboratingGuildCode` (Pattern A)
- `TransportMode` enumextension (64002) — adds `SharedGuildConvoy`, `FestivalSupportCaravan` (Pattern B)

**Namespaces:** `Nubimancy.CommunityEvent.[module]`

---

### Rini's Extensions

---

#### RiniDimensionalTournamentBrackets
**GUID:** `34e27c81-9ac6-4c89-9f83-7468d884c202` | **Range:** 53000–53799 | **Deps:** NimbusCoreFoundation, NimbusExhibition

**Modules (src/):** Arena, Championship, Exhibition, Fighter, Integration, Match, Qualification, Setup, Structure

**Key objects:**
- `ArenaProfile`, `MatchRecord`, `TournamentBracket`, `TournamentTemplate`, `Season` tables
- `QualificationPointLedger`, `EnvironmentalConditionLog`, `ExhibitionMatch`, `ChampionshipAward` tables
- `BracketGenerationEngine`, `MatchResultProcessor`, `EnvironmentalSafetyValidator` codeunits
- `EventHeader` tableextension (53040) — adds `PTETournamentBracketCode`, `PTEQualificationRequired`, `PTEEnvironmentalRiskClass` (Pattern A)
- `FacilityProfile` tableextension (53043) — adds `PTEArenaHazardRating`, `PTEPortalAccessEnabled`, `PTEUnderwaterCombatCapable` (Pattern A)
- `EventStatus` enumextension (53000) — adds `BracketSeeding`, `TournamentActive`, `ChampionshipFinals` (Pattern B)
- `RegistrationValidator` enumextension (53070) — value `TournamentQualification` → `TournamentQualificationValidator` (Pattern D)
- `TournamentQualificationValidator` codeunit (53071) — validates qualification scores and arena safety requirements

**Namespaces:** `Nubimancy.Tournament.[module]`

---

#### RiniFighterProgressionAnalytics
**GUID:** `0fb8da66-7fb6-45bc-baa9-ff44d272ef3a` | **Range:** 54000–54799 | **Deps:** NimbusCoreFoundation, NimbusExhibition

**Modules (src/):** CareerTransition, FighterProfile, HealthInjury, Integration, Mentorship, PerformanceAnalytics, SecurityConsulting, SkillTranslation, TrainingCamps

**Key objects:**
- `CareerTransitionPlan`, `PlacementOpportunity`, `SkillAssessment`, `SkillTranslationRule` tables
- `MentorshipAssignment`, `PerformanceMetric`, `InjuryRecord`, `MedicalClearance` tables
- `SkillTranslationEngine`, `MentorshipMatchingAlgorithm`, `PerformanceNormalizationEngine` codeunits
- `RegistrationEntry` tableextension (54040) — adds `PTEFighterCode`, `PTEQualificationScore`, `PTEPreferredArenaType`, `PTECareerPhase` (Pattern A)
- `RegistrationStatus` enumextension (54001) — adds `QualificationAssessment`, `MedicalClearancePending` (Pattern B)

**Namespaces:** `Nubimancy.FighterProgression.[module]`

---

#### RiniMultiRealmSportsBroadcasting
**GUID:** `07962a81-9ebf-4e4c-b78f-bc02213e5216` | **Range:** 55000–55799 | **Deps:** NimbusCoreFoundation, NimbusExhibition

**Modules (src/):** Communication, Enums, Integration, Narrative, Portal, Promotion

**Key objects:**
- `BroadcastMessage`, `BroadcastRecipient`, `FanEngagementMetric`, `HallOfFameEntry`, `SeasonNarrative` tables
- `PortalMageService`, `PortalReservation`, `LoyaltyProgram`, `PromotionalCampaign` tables
- `BroadcastDistributionEngine`, `PortalServiceCoordinator`, `TavernNetworkCoordinator` codeunits
- `EventHeaderExt` tableextension (55040) — Wave 1 broadcast fields (55040–55046)
- `EventHeader` tableextension (55047) — additional broadcast metadata (Pattern A; ID 55047 used because 55040 was taken)
- `ExhibitionEventType` enumextension (55010) — adds `LiveTournamentBroadcast`, `MultiRealmSimulcast` (Pattern B)

**Namespaces:** `Nubimancy.SportsBroadcasting.[module]`

---

### Weltina's Extensions

---

#### WeltinaAdvancedCreatureCareProtocols
**GUID:** `901c98e5-56bf-4b57-bedb-c6b6916eb74a` | **Range:** 56000–56799 | **Deps:** NimbusCoreFoundation, NimbusExhibition

**Modules (src/):** Breeding, Feeding, Integration, Rehabilitation, Research, Species, Tracking, Veterinary

**Key objects:**
- `SpeciesProfile`, `SpeciesCompatibilityMatrix`, `LifecycleStageDefinition` tables
- `BreedingRecord`, `FeedingRecord`, `CreatureBehavioralLog`, `CreatureHealthLog` tables
- `MedicationRecord`, `VeterinaryRecord`, `RehabilitationCase`, `DischargeAssessment` tables
- `FacilityProfile` tableextension (56040) — adds `HabitatType`, `ClimateControlEnabled`, `MaxCreatureCapacity`, `SpeciesCompatibilityGroupCode` (Pattern A)
- `ProgramSession` tableextension (56044) — adds `CreatureInteractionType`, `MaxVisitorGroup`, `SafetyBriefingRequired` (Pattern A)
- `FacilityType` enumextension (56003) — adds `NaturalHabitat`, `QuarantineZone`, `BreedingEnclosure` (Pattern B)

**Namespaces:** `Nubimancy.CreatureCare.[module]`

---

#### WeltinaPatronAuctionManagement
**GUID:** `039bd969-5321-4ad9-a355-17faa68f07b8` | **Range:** 57000–57799 | **Deps:** NimbusCoreFoundation, NimbusExhibition

**Modules (src/):** Auction, Compliance, Integration, Patronage, Provenance, Reporting, Sustainability

**Key objects:**
- `AuctionEvent`, `AuctionLot`, `AuctionBid` tables
- `ConservationSponsorship`, `PatronagePledge`, `PatronageTier`, `StandingOrder` tables
- `ProvenanceAuthPublisher` codeunit (57041) — publishes provenance authentication events
- `IntegrationEvents` codeunit (57799)
- `RegistrationEntry` tableextension (57040) — adds `PatronClassification`, `ConservationPledgeAmount`, `EthicalHarvestingCertified` (Pattern A)
- `RegistrationValidator` enumextension (57070) — value `PatronCreatureSafety` → `CreatureSafetyValidator` (Pattern D)
- `CreatureSafetyValidator` codeunit (57071) — returns false if Cancelled status or `EthicalHarvestingCertified` is false

**Published events (57799 / 57041):** Provenance authentication events

**Subscribed by:** DelyraEnchantmentRefreshServices (ProvenanceAuthSubscriber binds to 57799)

**Namespaces:** `Nubimancy.PatronAuction.[module]`

---

#### WeltinaMultiHabitatManagement
**GUID:** `3fa0b022-5335-4fbe-988f-ba1109d4ac1a` | **Range:** 58000–58799 | **Deps:** NimbusCoreFoundation, NimbusExhibition

**Modules (src/):** Campaign, Conservation, Consultation, Education, Emergency, Habitat, Intelligence, Integration, Research, Survey, Warden

**Key objects:**
- `HabitatProfile` table, `HabitatConfigurationSetup` page (58001)
- `WardenMission` table (58007), `WardenTerritory`, `WardenPerformanceRecord` tables
- `MigrationCorridor` table (58032) — OnInsert/OnModify fire `MigrationEventPublisher`
- `MigrationEventPublisher` codeunit (58004) — calls `CrossHeroRelayEvents.OnCreatureMigrationHazardAlerted()` (Pattern C)
- `EmergencyAlertNotifier` codeunit (58005) — fires `OnEmergencyAlertDispatched`
- `EmergencyAlertDelivery` codeunit (58034) — subscribes to `OnEmergencyAlertDispatched`
- `CreatureTransportSubscriber` codeunit (58006) — subscribes to `Codeunit::CrossHeroRelayEvents` `OnCreatureTransportNotified` (Pattern C)
- `City` tableextension (58040, Habitat/) — adds `ConservationPriorityZone`, `HabitatCorridorActive`, `BiodiversityRating` (Pattern A; distinct from existing CityExt at 58000)
- `ConservationContext` tableextension (58043) — adds `CreatureDensityScore`, `BiodiversityIndex`, `WildfireRiskLevel` (Pattern A)
- `ProjectStatus` enumextension (58002) — adds `ConservationImpactAssessment`, `WildlifeRescueActive` (Pattern B)
- `IntegrationEvents` codeunit (58799)

**Published events:** `CrossHeroRelayEvents.OnCreatureMigrationHazardAlerted` (via 80061); `OnEmergencyAlertDispatched` (58005)

**Subscribed events:** `CrossHeroRelayEvents` (80061) → `OnCreatureTransportNotified` (creates `CreatureTransportRequest`)

**Namespaces:** `Nubimancy.MultiHabitat.[Emergency|Habitat|Warden|Education|Intelligence|…]`
*(Note: some older files use `Weltina.HabitatManagement.Integration` — pre-existing inconsistency)*

---

### Delyra's Extensions

---

#### DelyraMultiplanarWorkCenters
**GUID:** `46a108f4-1aed-4f00-8170-7e09ad8f1d10` | **Range:** 59000–59799 | **Deps:** NimbusCoreFoundation, NimbusManufacturing

**Modules (src/):** Apprenticeship, Foundation, Integration, Quality, Resources, Scheduling, Sourcing, Stability

**Key objects:**
- `DimensionalWorkCenter`, `TemporalAnchorStatus`, `TemporalSchedule` tables
- `DimensionalQualityTest`, `MaterialStabilityRecord` tables
- `QualityCheckpoint` tableextension (59040) — adds `DimensionalStabilityRequired`, `TemporalAccelerationFactor`, `PlanarAnchorCode` (Pattern A)
- `CustomOrderSpecification` tableextension (59043) — adds `DimensionalPlaneRequirement`, `TemporalAnchorCode`, `TimeStreamSyncRequired` (Pattern A)
- `QualityCheckType` enumextension (59030) — adds `TemporalStabilityTest`, `DimensionalResonanceCheck`, `PlanarAlignmentVerify` (Pattern B)
- `CustomOrderProcessorStrategy` enumextension (59070) — value `DimensionalStability` → `DimensionalStabilityProcessor` (Pattern D)
- `DimensionalStabilityProcessor` codeunit (59071) — validates temporal anchor integrity and planar alignment

**Namespaces:** `Nubimancy.MultiplanarWork.[module]`

---

#### DelyraEnchantmentRefreshServices
**GUID:** `fb53db67-ebce-4f0b-b613-16d73528bd12` | **Range:** 60000–60799 | **Deps:** NimbusCoreFoundation, NimbusManufacturing

**Modules (src/):** Authentication, BulkInstitutional, Contract, CoreModel, Degradation, HazardousMaterials, Integration, Material, Process, Provenance

**Key objects:**
- `RefreshOrder`, `RefreshProcessStep`, `RefreshProcessTemplate` tables
- `MaterialPotencyRecord`, `MaterialProvenance`, `ProvenanceAuthRecord` tables
- `ProvenanceAuthSubscriber` codeunit — binds to `WeltinaPatronAuctionManagement` (57799) via numeric ID
- `InboundServiceRequestSubscriber` codeunit — binds to `ThorinDwarvenAleQualityTracking` (62799) via numeric ID
- `QualityMeasurement` tableextension (60040) — adds `EnchantmentPotencyLevel`, `MaterialDecayRate`, `HazardClassification` (Pattern A)
- `CustomOrder` tableextension (60043) — adds `EnchantmentRefreshRequired`, `RefreshComplexityTier`, `TemporalStabilityVerified` (Pattern A)
- `CustomOrderProcessorStrategy` enumextension (60070) — value `EnchantmentRefresh` → `EnchantmentRefreshProcessor` (Pattern D)
- `EnchantmentRefreshProcessor` codeunit (60071) — enforces refresh complexity tier and hazard classification checks

**Subscribed events (numeric ID — loose coupling, no dep required):**
- WeltinaPatronAuctionManagement (57799) → provenance auth events
- ThorinDwarvenAleQualityTracking (62799) → re-enchantment order events
- BranArcaneScrollProcessing (51006) → `OnHazardousCargoShipmentConfirmed`

**Namespaces:** `Nubimancy.EnchantmentRefresh.[module]`

---

#### DelyraPortalShopManagement
**GUID:** `73a0d05c-5cd3-43fa-8f98-eaa53856ce09` | **Range:** 61000–61799 | **Deps:** NimbusCoreFoundation, NimbusManufacturing

**Modules (src/):** Appointments, Contracts, Customer, Gateway, Integration, Inventory, Optimization, Tours, Transfer

**Key objects:**
- `PortalGateway`, `GatewayMaintenanceLog`, `PortalPickupSchedule` tables
- `CrossLocationReservation`, `LocationDemandProfile`, `PortalTransferOrder` tables
- `RetailLocationProfile` tableextension (61040) — adds `PortalGatewayCode`, `DimensionalAccessEnabled`, `CrossLocationInventorySync` (Pattern A)
- `CustomOrder` tableextension (61043) — adds `PortalDeliveryAvailable`, `CrossLocationPickupEnabled`, `PreferredPickupPortalCode` (Pattern A)
- `DemandPattern` enumextension (61060) — adds `PortalRushOrder`, `CrossDimensionalStanding` (Pattern B)
- `CustomOrderProcessorStrategy` enumextension (61070) — value `PortalDelivery` → `PortalDeliveryProcessor` (Pattern D)
- `PortalDeliveryProcessor` codeunit (61071) — coordinates cross-location pickup scheduling and gateway availability

**Namespaces:** `Nubimancy.PortalShop.[module]`

---

## Cross-Extension Integration Event Map

```
NimbusCoreFoundation (80799)
  └─ publishes: trade validation, guild, cultural, lunar, geographic, communication events
  └─ consumed by: NimbusSupply, NimbusExhibition, NimbusManufacturing (structural dep)

NimbusCoreFoundation (80061 — CrossHeroRelayEvents)
  └─ OnCreatureTransportNotified
       └─ fired by: BranMysticalRoutePlanning.CreatureTransportPublisher
       └─ subscribed by: WeltinaMultiHabitatManagement.CreatureTransportSubscriber
            → creates CreatureTransportRequest record
  └─ OnCreatureMigrationHazardAlerted
       └─ fired by: WeltinaMultiHabitatManagement.MigrationEventPublisher
       └─ subscribed by: BranMysticalRoutePlanning.MigrationAlertSubscriber
            → creates CreatureMigrationAlert record (visible in RouteCard FactBox)

NimbusSupply (81799)
  └─ publishes: OnAfterUpdateShipmentStatus, route cost/total events
  └─ consumed by:
       BranMysticalRoutePlanning → LivingCargoShipmentSubscriber (numeric 81799)
         (fires CreatureTransportPublisher.NotifyLivingCargoBooked on InTransit transition)

WeltinaPatronAuctionManagement (57799 / ProvenanceAuthPublisher 57041)
  └─ publishes: provenance authentication events
  └─ consumed by:
       DelyraEnchantmentRefreshServices → ProvenanceAuthSubscriber (numeric 57799)

ThorinDwarvenAleQualityTracking (62799 / ReEnchantmentOrderPublisher 62065)
  └─ publishes: re-enchantment order events
  └─ consumed by:
       DelyraEnchantmentRefreshServices → InboundServiceRequestSubscriber (numeric 62799)

BranArcaneScrollProcessing (51006)
  └─ publishes: OnHazardousCargoShipmentConfirmed
  └─ consumed by:
       DelyraEnchantmentRefreshServices (numeric 51006)
```

**Living cargo flow (full chain):**
```
NimbusSupply shipment → InTransit
  → BranMysticalRoutePlanning.LivingCargoShipmentSubscriber (numeric 81799)
    → CreatureTransportPublisher.NotifyLivingCargoBooked()
      → CrossHeroRelayEvents.OnCreatureTransportNotified (80061)
        → WeltinaMultiHabitatManagement.CreatureTransportSubscriber
          → CreatureTransportRequest record created
```

**Migration hazard flow:**
```
WeltinaMultiHabitatManagement.MigrationCorridor (insert/modify)
  → MigrationEventPublisher.PublishMigrationUpdated()
    → CrossHeroRelayEvents.OnCreatureMigrationHazardAlerted (80061)
      → BranMysticalRoutePlanning.MigrationAlertSubscriber
        → CreatureMigrationAlert record created
          → visible in RouteCard FactBox (RouteCard.PageExt 50042)
```

**Pattern D fan-out at runtime:**
```
NimbusSupply.ShippingCostCalculator → Enum::CargoSpecialHandler.Ordinals()
  → Standard (pass-through)
  → LivingCargo → LivingCargoHandler (BranMysticalRoutePlanning)
  → EnchantedBarrel → AlePreservationHandler (ThorinDwarvenAleQualityTracking)

NimbusExhibition.RegistrationProcessor → Enum::RegistrationValidator.Ordinals()
  → Standard (pass-through)
  → TournamentQualification → TournamentQualificationValidator (RiniDimensionalTournamentBrackets)
  → PatronCreatureSafety → CreatureSafetyValidator (WeltinaPatronAuctionManagement)

NimbusManufacturing.CustomOrderProcessor → Enum::CustomOrderProcessorStrategy.Ordinals()
  → Standard (pass-through)
  → DimensionalStability → DimensionalStabilityProcessor (DelyraMultiplanarWorkCenters)
  → EnchantmentRefresh → EnchantmentRefreshProcessor (DelyraEnchantmentRefreshServices)
  → PortalDelivery → PortalDeliveryProcessor (DelyraPortalShopManagement)
```

---

## AL Conventions (As Built)

### Object naming
- No vendor prefixes on base objects: `table City`, `page CityList`, not `table "NUB City"`
- No spaces in object names: `WardenMission`, not `"Warden Mission"`
- Fields on base objects: no prefix, camelCase — `field(1; MissionNo.; Code[20])`
- Fields on tableextensions from hero PTEs: use extension's ID range as field number — `field(50040; LivingCargo; Boolean)`; some files use a `PTE` prefix on field names (both conventions exist in the codebase)

### File naming
`ObjectName.ObjectType.al` — `City.Table.al`, `RouteCard.PageExt.al`, `MigrationEventPublisher.Codeunit.al`

### Namespace pattern
`Nubimancy.[ExtensionShortName].[Module]`
- CoreFoundation: `Nubimancy.CoreFoundation.Geographic`
- Supply: `Nubimancy.Supply.Route`
- BranMysticalRoutePlanning: `Nubimancy.MysticalRoute.Migration`
- WeltinaMultiHabitatManagement: `Nubimancy.MultiHabitat.Emergency`

### IntegrationEvents codeunit convention
Each extension reserves the top-of-range ID for its central `IntegrationEvents` codeunit (e.g., 80799, 81799). Domain-specific publisher codeunits (`MigrationEventPublisher`, `ProvenanceAuthPublisher`, `CrossHeroRelayEvents`) are separate objects with their own IDs. Subscribers use the numeric ID of whichever codeunit *declares* the event (not the publisher that *calls* it).

### Known pre-existing namespace inconsistency
Some WeltinaMultiHabitatManagement files use `Weltina.HabitatManagement.*` instead of `Nubimancy.MultiHabitat.*`. This is a mixed-namespace situation in that extension only.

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

*Note: `a1c7e3b9-5d42-4f8a-9b6e-2c8d0f4a7e31` is BranMysticalRoutePlanning's GUID per app.json — not in the original pool above, which was generated pre-build.*

---

*Updated 2026-02-26 to reflect full 4-layer dependency infrastructure. Previous version reflected commit 2eae25d; this version reflects commit 872fad7.*
