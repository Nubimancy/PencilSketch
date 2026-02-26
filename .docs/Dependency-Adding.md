# Dependency-Adding Plan

**Purpose:** Implement the full formal dependency infrastructure originally designed for Nubimancy, demonstrating every BC extensibility pattern a real AppSource ecosystem uses.
**Status:** Planning — not yet implemented
**Date:** 2026-02-26

---

## 1. Original Architecture Vision

The following is the intended layered architecture from the original planning document (`Knowledge/ArchitecturePlanning.md`, last updated 2025-09-28). This is the end-state we are implementing.

### Strategic Overview

> **Total Scope:** 38 Applications (19 production + 19 test apps)
> - 4 AppSource Applications (Nimbus Core, Supply, Exhibition, Manufacturing)
> - 15 PTE Components (hero-specific magical extensions)
> - 19 Test Applications

### Architecture Visual

```mermaid
flowchart TD
    BC[Business Central — Foundation Layer]
    NC[Nimbus Core Foundation — Cities · Guilds · Communication · Commerce Rules]
    NS[Nimbus Supply — Logistics & Distribution]
    NE[Nimbus Exhibition — Events & Services]
    NM[Nimbus Manufacturing — Production & Retail]
    Bran[Bran Brightwood — Caravans of Fortune]
    Rini[Rini Glar — The Pinnacle League]
    Weltina[Weltina Boons — Haven Wildlife Preserve]
    Delyra[Delyra — Art of Facts Shops]
    Thorin[Thorin Caskmantle — Port & Pour]

    BC --> NC
    NC --> NS
    NC --> NE
    NC --> NM

    NS --> Bran
    NS --> Thorin
    NE --> Rini
    NE --> Weltina
    NM --> Delyra

    Bran -.->|Shared Routes| Thorin
    Bran -.->|Material Shipping| Delyra
    Rini -.->|Educational Events| Weltina

    classDef foundation fill:#e1f5fe,stroke:#01579b,stroke-width:3px
    classDef core fill:#f3e5f5,stroke:#4a148c,stroke-width:3px
    classDef appsource fill:#e8f5e8,stroke:#1b5e20,stroke-width:3px
    classDef heroes fill:#fff3e0,stroke:#e65100,stroke-width:3px
    class BC foundation
    class NC core
    class NS,NE,NM appsource
    class Bran,Rini,Weltina,Delyra,Thorin heroes
```

### Layer Breakdown (from original planning doc)

**Layer 1 — Business Central:** Core BC functionality. All heroes require this foundation.

**Layer 2 — Nimbus Core Foundation (AppSource):** Cities & Trade Registry, Guild Management, Inter-Realm Communication Hub, Cultural Commerce Rules, Trade Compliance Engine, Lunar Cycle Tracker. **ALL heroes depend on this layer.**

**Layer 3 — Specialized Guilds (AppSource):**
- **Nimbus Supply** — multi-location inventory, route planning, logistics, warehouse, transfer orders. Primary heroes: Bran, Thorin.
- **Nimbus Exhibition** — event/tournament management, registration, facility scheduling, service projects, educational programs. Primary heroes: Rini, Weltina.
- **Nimbus Manufacturing** — production planning, BOM, work centers, quality control, custom orders, retail. Primary hero: Delyra.

**Layer 4 — Hero Specializations (PTE):** Custom extensions that *enhance* AppSource capabilities with hero-specific magic. Each PTE formally depends on Nimbus Core + its assigned Nimbus specialty app.

| Hero | PTE Extensions | Dependencies |
|------|----------------|--------------|
| Bran | MysticalRoutePlanning, ArcaneScrollProcessing, CaravanFestivalCoordination | Core + Supply |
| Rini | DimensionalTournamentBrackets, FighterProgressionAnalytics, MultiRealmSportsBroadcasting | Core + Exhibition |
| Weltina | AdvancedCreatureCareProtocols, PatronAuctionManagement, MultiHabitatManagement | Core + Exhibition |
| Delyra | MultiplanarWorkCenters, EnchantmentRefreshServices, PortalShopManagement | Core + Manufacturing |
| Thorin | DwarvenAleQualityTracking, TavernNetworkRelationshipManagement, CommunityEventOrchestration | Core + Supply |

### Cross-Hero Integration Points (from original doc)

- **Bran ↔ Thorin:** Shared shipping routes and warehouse facilities
- **Bran ↔ Delyra:** Rare material shipping for enchantments, artifact deliveries
- **Rini ↔ Weltina:** Cross-promotional educational programs and events
- **All Heroes:** Nimbus Core world data and guild coordination systems

---

## 2. Current State vs. Target State

### app.json Dependency Gaps

| Extension | Current deps | Target deps | Gap |
|-----------|-------------|-------------|-----|
| NimbusManufacturing | none | NimbusCoreFoundation | missing Core |
| BranMysticalRoutePlanning | Core + Supply | Core + Supply | ✅ complete |
| BranArcaneScrollProcessing | none | Core + Supply | missing both |
| BranCaravanFestivalCoordination | none | Core + Supply | missing both |
| RiniDimensionalTournamentBrackets | none | Core + Exhibition | missing both |
| RiniFighterProgressionAnalytics | none | Core + Exhibition | missing both |
| RiniMultiRealmSportsBroadcasting | none | Core + Exhibition | missing both |
| WeltinaAdvancedCreatureCareProtocols | none | Core + Exhibition | missing both |
| WeltinaPatronAuctionManagement | none | Core + Exhibition | missing both |
| WeltinaMultiHabitatManagement | none | Core + Exhibition | missing both |
| DelyraMultiplanarWorkCenters | none | Core + Manufacturing | missing both |
| DelyraEnchantmentRefreshServices | none | Core + Manufacturing | missing both |
| DelyraPortalShopManagement | none | Core + Manufacturing | missing both |
| ThorinDwarvenAleQualityTracking | none | Core + Supply | missing both |
| ThorinTavernNetworkRelationshipManagement | none | Core + Supply | missing both |
| ThorinCommunityEventOrchestration | none | Core + Supply | missing both |

### Lateral Cross-Hero Subscriptions (peer-to-peer, require special treatment)

Formal peer-to-peer app.json dependencies are **not permitted** — BC produces circular dependency errors. These must be solved using Pattern C (relay via lower layer) or numeric-ID subscriptions where unidirectional.

| Subscriber | Listens to | Event | Current style | Required fix |
|------------|------------|-------|--------------|--------------|
| BranMysticalRoutePlanning | WeltinaMultiHabitatManagement `MigrationEventPublisher` (58004) | `OnCreatureMigrationUpdated` | Type name — broken (no dep) | Move to Core relay |
| WeltinaMultiHabitatManagement | BranMysticalRoutePlanning `CreatureTransportIntegrationEvents` (50025) | `OnLivingCargoShipmentBooked` | Type name — broken (no dep) | Move to Core relay |
| DelyraEnchantmentRefreshServices | WeltinaPatronAuctionManagement (57799) | `OnAuctionLotProvenanceReady` | Numeric ID ✅ | Keep as-is |
| DelyraEnchantmentRefreshServices | ThorinDwarvenAleQualityTracking (62799) | `OnBarrelReEnchantmentScheduled` | Numeric ID ✅ | Keep as-is |
| DelyraEnchantmentRefreshServices | BranArcaneScrollProcessing (51006) | `OnHazardousCargoShipmentConfirmed` | Numeric ID ✅ | Keep as-is |

---

## 3. AL Dependency Pattern Catalogue

Four patterns are used in this solution. Every hero PTE must demonstrate at least Pattern A and Pattern B. Pattern C replaces the broken Bran↔Weltina lateral wiring. Pattern D is implemented in each Nimbus AppSource app with at least two hero PTEs extending it.

---

### Pattern A — TableExtension / PageExtension

**When to use:** The hero PTE enriches a Nimbus AppSource record with domain-specific fields. This is the primary proof that the formal app.json dependency is real — the PTE directly extends the parent app's objects.

**Model already in place:** `BranMysticalRoutePlanning` extends `NimbusSupply`:

```al
// BranMysticalRoutePlanning\src\Integration\ShipmentLine.TableExt.al
namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply.Logistics;

tableextension 50040 "BranMRP ShipmentLine" extends ShipmentLine
{
    fields
    {
        field(50040; LivingCargo; Boolean) { Caption = 'Living Cargo'; }
        field(50041; SpeciesCode; Code[20]) { Caption = 'Species Code'; }
    }
}
```

**New example — Thorin extends `ShipmentLine` with ale preservation:**

```al
// ThorinDwarvenAleQualityTracking\src\Preservation\ShipmentLine.TableExt.al
namespace Nubimancy.DwarvenAle.Preservation;

using Nubimancy.Supply.Logistics;

tableextension 62040 "Thorin ShipmentLine" extends ShipmentLine
{
    fields
    {
        field(62040; AleGrade; Code[10])
        {
            Caption = 'Ale Grade';
            TableRelation = "Ale Type".Code;
        }
        field(62041; PreservationExpiryDate; Date) { Caption = 'Preservation Expiry'; }
        field(62042; OptimalDeliveryWindowEnd; Date) { Caption = 'Optimal Delivery By'; }
    }
}
```

**New example — Delyra extends `CustomOrder` with enchantment requirements:**

```al
// DelyraEnchantmentRefreshServices\src\CoreModel\CustomOrder.TableExt.al
namespace Nubimancy.EnchantmentRefresh.CoreModel;

using Nubimancy.Manufacturing.CustomOrder;

tableextension 60040 "Delyra CustomOrder" extends CustomOrder
{
    fields
    {
        field(60040; EnchantmentRefreshRequired; Boolean) { Caption = 'Enchantment Refresh Required'; }
        field(60041; RefreshComplexityTier; Integer) { Caption = 'Refresh Complexity Tier'; MinValue = 1; MaxValue = 4; }
        field(60042; TemporalStabilityVerified; Boolean) { Caption = 'Temporal Stability Verified'; }
    }
}
```

**New example — Rini extends `EventHeader` with tournament bracket metadata:**

```al
// RiniDimensionalTournamentBrackets\src\Integration\EventHeader.TableExt.al
namespace Nubimancy.Tournament.Integration;

using Nubimancy.Exhibition.Event;

tableextension 53040 "Rini EventHeader" extends EventHeader
{
    fields
    {
        field(53040; TournamentBracketCode; Code[20]) { Caption = 'Tournament Bracket'; }
        field(53041; QualificationRequired; Boolean) { Caption = 'Qualification Required'; }
        field(53042; EnvironmentalRiskClass; Integer) { Caption = 'Environmental Risk Class'; MinValue = 1; MaxValue = 5; }
    }
}
```

PageExtensions follow the same pattern — extend a Nimbus page to surface the new fields.

---

### Pattern B — EnumExtension

**When to use:** The hero PTE needs to add new valid values to a Nimbus enum — new shipment statuses, event types, geographic challenge types, etc. All 55 Nimbus enums are already declared `Extensible = true`, so no changes to the base apps are required.

**Example 1 — Thorin extends `ShipmentStatus` (81003, NimbusSupply):**

```al
// ThorinDwarvenAleQualityTracking\src\AleType\ShipmentStatus.EnumExt.al
namespace Nubimancy.DwarvenAle.AleType;

using Nubimancy.Supply.Logistics;

enumextension 62003 "Thorin ShipmentStatus" extends ShipmentStatus
{
    value(62003; PreservationAlert) { Caption = 'Preservation Alert'; }
    value(62004; TemperatureBreached) { Caption = 'Temperature Breached'; }
}
```

**Example 2 — Rini extends `EventStatus` (82000, NimbusExhibition):**

```al
// RiniDimensionalTournamentBrackets\src\Structure\EventStatus.EnumExt.al
namespace Nubimancy.Tournament.Structure;

using Nubimancy.Exhibition.Event;

enumextension 53000 "Rini EventStatus" extends EventStatus
{
    value(53000; BracketSeeding) { Caption = 'Bracket Seeding'; }
    value(53001; TournamentActive) { Caption = 'Tournament Active'; }
    value(53002; ChampionshipFinals) { Caption = 'Championship Finals'; }
}
```

**Example 3 — Bran extends `GeographicChallengeType` (80005, NimbusCoreFoundation):**

```al
// BranMysticalRoutePlanning\src\Geographic\GeographicChallengeType.EnumExt.al
namespace Nubimancy.MysticalRoute.Geographic;

using Nubimancy.CoreFoundation.Geographic;

enumextension 50005 "Bran GeographicChallengeType" extends GeographicChallengeType
{
    value(50005; LivingCargoHazard) { Caption = 'Living Cargo Hazard'; }
    value(50006; MigrationCorridor) { Caption = 'Active Migration Corridor'; }
    value(50007; PortalInstability) { Caption = 'Portal Instability Zone'; }
}
```

**Example 4 — Delyra extends `QualityCheckType` (83030, NimbusManufacturing):**

```al
// DelyraMultiplanarWorkCenters\src\Quality\QualityCheckType.EnumExt.al
namespace Nubimancy.MultiplanarWork.Quality;

using Nubimancy.Manufacturing.Quality;

enumextension 59030 "Delyra QualityCheckType" extends QualityCheckType
{
    value(59030; TemporalStabilityTest) { Caption = 'Temporal Stability Test'; }
    value(59031; DimensionalResonanceCheck) { Caption = 'Dimensional Resonance Check'; }
    value(59032; PlanarAlignmentVerify) { Caption = 'Planar Alignment Verify'; }
}
```

---

### Pattern C — Lower-Layer Event Relay

**Problem:** Bran↔Weltina have a bidirectional integration (living cargo shipments notify Weltina; creature migration alerts notify Bran). Peer-to-peer app.json dependencies are circular and BC rejects them. The existing code uses `Codeunit::MigrationEventPublisher` / `Codeunit::CreatureTransportIntegrationEvents` by type name with no formal dep declared — these are latent compile failures.

**Solution:** Move the cross-hero event *declarations* down to NimbusCoreFoundation, which both apps already depend on. NimbusCoreFoundation gains a dedicated relay codeunit. Each hero PTE *fires* Core's relay events (as a caller, which it can do via its dep) and the other hero PTE *subscribes* to Core's relay codeunit using its type name.

**Step 1 — Add to NimbusCoreFoundation: new `CrossHeroRelayEvents` codeunit (ID 80060)**

```al
// NimbusCoreFoundation\src\Integration\CrossHeroRelayEvents.Codeunit.al
namespace Nubimancy.CoreFoundation.Integration;

codeunit 80060 CrossHeroRelayEvents
{
    /// <summary>
    /// Fired by BranMysticalRoutePlanning when a living cargo shipment goes InTransit.
    /// WeltinaMultiHabitatManagement subscribes to prepare habitat and care protocols.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnCreatureTransportNotified(
        ShipmentNo: Code[20];
        SpeciesCode: Code[20];
        Quantity: Decimal;
        OriginLocationCode: Code[10];
        DestinationLocationCode: Code[10];
        ExpectedArrival: Date)
    begin
    end;

    /// <summary>
    /// Fired by WeltinaMultiHabitatManagement when a migration corridor changes.
    /// BranMysticalRoutePlanning subscribes to create route hazard alerts.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnCreatureMigrationHazardAlerted(
        SpeciesCode: Code[20];
        CorridorFrom: Code[20];
        CorridorTo: Code[20];
        Severity: Integer;
        MigrationDate: Date;
        Notes: Text[250])
    begin
    end;
}
```

**Step 2 — BranMysticalRoutePlanning fires the relay event (replacing CreatureTransportPublisher):**

```al
// BranMysticalRoutePlanning\src\Integration\CreatureTransportPublisher.Codeunit.al
namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.CoreFoundation.Integration;  // CrossHeroRelayEvents is in Core

codeunit 50024 CreatureTransportPublisher
{
    procedure NotifyLivingCargoBooked(ShipmentNo: Code[20]; SpeciesCode: Code[20];
        Quantity: Decimal; OriginCode: Code[10]; DestCode: Code[10]; Arrival: Date)
    var
        RelayEvents: Codeunit CrossHeroRelayEvents;
    begin
        RelayEvents.OnCreatureTransportNotified(
            ShipmentNo, SpeciesCode, Quantity, OriginCode, DestCode, Arrival);
    end;
}
```

**Step 3 — WeltinaMultiHabitatManagement subscribes to Core's relay codeunit (type-based, dep exists):**

```al
// WeltinaMultiHabitatManagement\src\Integration\CreatureTransportSubscriber.Codeunit.al
namespace Nubimancy.MultiHabitat.Integration;

using Nubimancy.CoreFoundation.Integration;  // dep on Core exists

codeunit 58006 CreatureTransportSubscriber
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::CrossHeroRelayEvents,
        'OnCreatureTransportNotified', '', false, false)]
    local procedure OnLivingCargoShipmentBooked(
        ShipmentNo: Code[20]; SpeciesCode: Code[20]; Quantity: Decimal;
        OriginLocationCode: Code[10]; DestinationLocationCode: Code[10]; ExpectedArrival: Date)
    begin
        // create CreatureTransportRequest as before
    end;
}
```

**Step 4 — WeltinaMultiHabitatManagement fires the migration relay (MigrationEventPublisher updated):**

```al
// fires CrossHeroRelayEvents.OnCreatureMigrationHazardAlerted instead of own event
RelayEvents.OnCreatureMigrationHazardAlerted(SpeciesCode, CorridorFrom, CorridorTo, ...);
```

**Step 5 — BranMysticalRoutePlanning subscribes to Core's relay codeunit (type-based, dep exists):**

```al
// BranMysticalRoutePlanning\src\Migration\MigrationAlertSubscriber.Codeunit.al
namespace Nubimancy.MysticalRoute.Migration;

using Nubimancy.CoreFoundation.Integration;

codeunit 50004 MigrationAlertSubscriber
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::CrossHeroRelayEvents,
        'OnCreatureMigrationHazardAlerted', '', false, false)]
    local procedure HandleCreatureMigrationUpdated(...)
    begin
        // create CreatureMigrationAlert as before
    end;
}
```

**Delyra's existing lateral subscriptions** (Thorin 62799, Weltina 57799, Bran 51006) use numeric IDs and are unidirectional — **no circular dep risk, keep as-is.** They are correct BC practice for permanent one-way loose coupling where the publishing app has no need to know about the subscriber.

---

### Pattern D — Interface + Enum Dependency Injection

**When to use:** A Nimbus AppSource app needs to call back into hero PTEs without knowing them. Instead of coupling directly or using events, the AppSource app defines an interface + extensible enum. Hero PTEs extend the enum and provide implementations. The AppSource app fans out through all registered enum values at runtime.

**Why this is powerful:** The Nimbus app never imports any hero PTE. Hero PTEs inject themselves purely by extending the enum. Adding a new hero PTE in the future requires zero changes to the Nimbus app.

#### D1 — NimbusSupply: `ICargoSpecialHandler`

**New objects in NimbusSupply:**

```al
// NimbusSupply\src\Logistics\ICargoSpecialHandler.Interface.al
namespace Nubimancy.Supply.Logistics;

interface ICargoSpecialHandler
{
    /// <summary>Called during shipment confirmation to apply special cargo requirements.</summary>
    procedure ValidateCargo(var ShipmentLine: Record ShipmentLine): Boolean;
    /// <summary>Returns the display name for this handler type.</summary>
    procedure GetHandlerName(): Text[50];
}
```

```al
// NimbusSupply\src\Logistics\CargoSpecialHandler.Enum.al
namespace Nubimancy.Supply.Logistics;

enum 81070 CargoSpecialHandler implements ICargoSpecialHandler
{
    Extensible = true;
    value(0; Standard)
    {
        Caption = 'Standard';
        Implementation = ICargoSpecialHandler = StandardCargoHandler;
    }
}
```

```al
// NimbusSupply calls all registered handlers during shipment confirmation:
// NimbusSupply\src\Logistics\ShipmentConfirmationEngine.Codeunit.al
local procedure ApplySpecialCargoHandlers(var ShipmentLine: Record ShipmentLine)
var
    HandlerOrdinal: Integer;
    HandlerEnum: Enum CargoSpecialHandler;
    Handler: Interface ICargoSpecialHandler;
begin
    foreach HandlerOrdinal in Enum::CargoSpecialHandler.Ordinals() do begin
        HandlerEnum := Enum::CargoSpecialHandler.FromInteger(HandlerOrdinal);
        Handler := HandlerEnum;
        Handler.ValidateCargo(ShipmentLine);
    end;
end;
```

**BranMysticalRoutePlanning extends the enum:**

```al
// BranMysticalRoutePlanning\src\Integration\CargoSpecialHandler.EnumExt.al
namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply.Logistics;

enumextension 50070 "Bran CargoSpecialHandler" extends CargoSpecialHandler
{
    value(50070; LivingCargo)
    {
        Caption = 'Living Cargo';
        Implementation = ICargoSpecialHandler = LivingCargoHandler;
    }
}
```

```al
// BranMysticalRoutePlanning\src\Integration\LivingCargoHandler.Codeunit.al
namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply.Logistics;

codeunit 50071 LivingCargoHandler implements ICargoSpecialHandler
{
    procedure ValidateCargo(var ShipmentLine: Record ShipmentLine): Boolean
    begin
        // enforce that SpeciesCode is populated when LivingCargo = true
        if ShipmentLine.LivingCargo and (ShipmentLine.SpeciesCode = '') then
            Error('Species Code required for living cargo shipments.');
        exit(true);
    end;

    procedure GetHandlerName(): Text[50]
    begin
        exit('Living Cargo Handler');
    end;
}
```

**ThorinDwarvenAleQualityTracking extends the same enum independently:**

```al
// ThorinDwarvenAleQualityTracking\src\Preservation\CargoSpecialHandler.EnumExt.al
enumextension 62070 "Thorin CargoSpecialHandler" extends CargoSpecialHandler
{
    value(62070; EnchantedBarrel)
    {
        Caption = 'Enchanted Barrel';
        Implementation = ICargoSpecialHandler = AlePreservationHandler;
    }
}
```

```al
// ThorinDwarvenAleQualityTracking\src\Preservation\AlePreservationHandler.Codeunit.al
codeunit 62071 AlePreservationHandler implements ICargoSpecialHandler
{
    procedure ValidateCargo(var ShipmentLine: Record ShipmentLine): Boolean
    begin
        // warn if PreservationExpiryDate will lapse before delivery window
        if ShipmentLine.PreservationExpiryDate < ShipmentLine.OptimalDeliveryWindowEnd then
            Message('Warning: preservation enchantment may expire before optimal delivery window.');
        exit(true);
    end;

    procedure GetHandlerName(): Text[50]
    begin
        exit('Ale Preservation Handler');
    end;
}
```

#### D2 — NimbusExhibition: `IEventRegistrationValidator`

**New objects in NimbusExhibition:**

```al
// NimbusExhibition\src\Event\IEventRegistrationValidator.Interface.al
namespace Nubimancy.Exhibition.Event;

interface IEventRegistrationValidator
{
    /// <summary>Validates a registration entry before acceptance. Return false to reject.</summary>
    procedure ValidateRegistration(var RegistrationEntry: Record RegistrationEntry): Boolean;
    procedure GetValidatorName(): Text[50];
}
```

```al
enum 82070 RegistrationValidator implements IEventRegistrationValidator
{
    Extensible = true;
    value(0; Standard) { Implementation = IEventRegistrationValidator = StandardRegistrationValidator; }
}
```

**RiniDimensionalTournamentBrackets extends it:**

```al
enumextension 53070 "Rini RegistrationValidator" extends RegistrationValidator
{
    value(53070; TournamentQualification)
    {
        Caption = 'Tournament Qualification';
        Implementation = IEventRegistrationValidator = TournamentQualificationValidator;
    }
}
// TournamentQualificationValidator enforces bracket qualification score thresholds,
// arena-specific cultural requirements, and fighter safety classifications.
```

**WeltinaPatronAuctionManagement extends it independently:**

```al
enumextension 57070 "Weltina RegistrationValidator" extends RegistrationValidator
{
    value(57070; PatronCreatureSafety)
    {
        Caption = 'Patron Creature Safety';
        Implementation = IEventRegistrationValidator = CreatureSafetyValidator;
    }
}
// CreatureSafetyValidator enforces patron safety prerequisites, age requirements,
// and warden-approved interaction protocols before auction lot registration.
```

#### D3 — NimbusManufacturing: `ICustomOrderProcessor`

```al
// NimbusManufacturing\src\CustomOrder\ICustomOrderProcessor.Interface.al
interface ICustomOrderProcessor
{
    procedure ProcessOrder(var CustomOrder: Record CustomOrder): Boolean;
    procedure GetProcessorName(): Text[50];
}

enum 83070 CustomOrderProcessor implements ICustomOrderProcessor
{
    Extensible = true;
    value(0; Standard) { Implementation = ICustomOrderProcessor = StandardOrderProcessor; }
}
```

**All three Delyra PTEs extend it:**

```al
// DelyraMultiplanarWorkCenters: value(59070; DimensionalStability) → DimensionalStabilityProcessor
// — validates temporal anchor integrity before committing a pocket-dimension work order

// DelyraEnchantmentRefreshServices: value(60070; EnchantmentRefresh) → EnchantmentRefreshProcessor
// — enforces refresh complexity tier, rare material availability, and hazard classification

// DelyraPortalShopManagement: value(61070; PortalDelivery) → PortalDeliveryProcessor
// — coordinates cross-location pickup scheduling and gateway availability
```

---

## 4. Per-Extension Implementation Plan

### NimbusCoreFoundation

**New objects:**
- Codeunit 80060 `CrossHeroRelayEvents` — two IntegrationEvent procedures (Pattern C)

**No app.json changes needed.**

---

### NimbusSupply

**New objects:**
- Interface 81068 `ICargoSpecialHandler`
- Enum 81070 `CargoSpecialHandler` implements `ICargoSpecialHandler` (Extensible = true) with base `Standard` value (Pattern D1)
- Codeunit 81068 `StandardCargoHandler` (default implementation — pass-through)
- Call-through logic added to shipment confirmation codeunit

**No app.json changes needed.**

---

### NimbusExhibition

**New objects:**
- Interface 82068 `IEventRegistrationValidator`
- Enum 82070 `RegistrationValidator` implements `IEventRegistrationValidator` (Extensible = true) (Pattern D2)
- Codeunit 82068 `StandardRegistrationValidator`
- Call-through in registration processing codeunit

**No app.json changes needed.**

---

### NimbusManufacturing

**app.json:** Add dependency on NimbusCoreFoundation.

**New objects:**
- Interface 83068 `ICustomOrderProcessor`
- Enum 83070 `CustomOrderProcessor` implements `ICustomOrderProcessor` (Extensible = true) (Pattern D3)
- Codeunit 83068 `StandardOrderProcessor`
- Tableextension on NimbusCoreFoundation `Guild` (add `ManufacturingCertificationRequired: Boolean`, `WorkshopType: Code[20]`) (Pattern A)

---

### BranMysticalRoutePlanning

**app.json:** Already has Core + Supply. No changes.

**Existing Pattern A** (keep): `ShipmentLine` tableextension (50040), `RouteCard` pageextension (50042).

**Fix lateral subscription** (Pattern C):
- Update `CreatureTransportPublisher` (50024) to call `CrossHeroRelayEvents.OnCreatureTransportNotified` instead of its own codeunit
- Retire `CreatureTransportIntegrationEvents` codeunit (50025) — events moved to Core relay
- Update `MigrationAlertSubscriber` (50004): subscribe to `Codeunit::CrossHeroRelayEvents` `OnCreatureMigrationHazardAlerted` instead of `Codeunit::MigrationEventPublisher`
- Remove `using Nubimancy.MultiHabitat.Integration`

**Fix vertical subscription** (Pattern C prep): `LivingCargoShipmentSubscriber` (50041) subscribes to NimbusSupply 81799. Already has dep — convert numeric `81799` to `Codeunit::IntegrationEvents` type-name subscription.

**New Pattern B:** `GeographicChallengeType.EnumExt.al` (50005) — adds LivingCargoHazard, MigrationCorridor, PortalInstability.

**New Pattern D:** `CargoSpecialHandler.EnumExt.al` (50070) + `LivingCargoHandler.Codeunit.al` (50071).

---

### BranArcaneScrollProcessing

**app.json:** Add NimbusCoreFoundation + NimbusSupply.

**New Pattern A:** `ShipmentHeader.TableExt.al` (51040) — fields: `ScrollPreservationRequired: Boolean`, `ScrollType: Code[20]`, `ClimateCompatibilityChecked: Boolean`.

**New Pattern B:** `RouteDifficultyLevel.EnumExt.al` (51001) — adds `ArcaneInterference` value (scroll delivery routes affected by magical turbulence).

---

### BranCaravanFestivalCoordination

**app.json:** Add NimbusCoreFoundation + NimbusSupply.

**New Pattern A:**
- `RouteHeader.TableExt.al` (52040) — fields: `FestivalCode: Code[20]`, `FestivalRouteEnabled: Boolean`, `MerchantNetworkSize: Integer`
- `City.TableExt.al` (52041) — fields (via Core dep): `MarketActivityLevel: Option Low,Normal,High,Festival`, `PeakSeasonStart: Date`, `PeakSeasonEnd: Date`

**New Pattern B:** `TransportMode.EnumExt.al` (52002) — adds `FestivalCaravan` (large coordinated multi-merchant convoy).

---

### RiniDimensionalTournamentBrackets

**app.json:** Add NimbusCoreFoundation + NimbusExhibition.
(Code already uses `Database::City` and `using Nubimancy.CoreFoundation.Geographic` — adding deps makes these compile-valid.)

**New Pattern A:**
- `EventHeader.TableExt.al` (53040) — fields: `TournamentBracketCode`, `QualificationRequired`, `EnvironmentalRiskClass`
- `FacilityProfile.TableExt.al` (53041) — fields: `ArenaHazardRating: Integer`, `PortalAccessEnabled: Boolean`, `UnderwaterCombatCapable: Boolean`

**New Pattern B:** `EventStatus.EnumExt.al` (53000) — adds BracketSeeding, TournamentActive, ChampionshipFinals.

**New Pattern D:** `RegistrationValidator.EnumExt.al` (53070) + `TournamentQualificationValidator.Codeunit.al` (53071).

---

### RiniFighterProgressionAnalytics

**app.json:** Add NimbusCoreFoundation + NimbusExhibition.

**New Pattern A:** `RegistrationEntry.TableExt.al` (54040) — fields: `FighterCode: Code[20]`, `QualificationScore: Decimal`, `PreferredArenaType: Code[20]`, `CareerPhase: Code[20]`.

**New Pattern B:** `RegistrationStatus.EnumExt.al` (54001) — adds `QualificationAssessment`, `MedicalClearancePending`.

---

### RiniMultiRealmSportsBroadcasting

**app.json:** Add NimbusCoreFoundation + NimbusExhibition.
(Code already uses `Database::"Event Header"` and `using Nubimancy.Exhibition.Events` — adding deps makes these compile-valid.)

**New Pattern A:** `EventHeader.TableExt.al` (55040) — fields: `BroadcastEnabled: Boolean`, `BroadcastPriority: Option Normal,High,Urgent`, `TavernNetworkIncluded: Boolean`, `LastBroadcastMessageNo: Code[20]`.

**New Pattern B:** `ExhibitionEventType.EnumExt.al` (55010) — adds `LiveTournamentBroadcast`, `MultiRealmSimulcast`.

---

### WeltinaAdvancedCreatureCareProtocols

**app.json:** Add NimbusCoreFoundation + NimbusExhibition.

**New Pattern A:**
- `FacilityProfile.TableExt.al` (56040) — fields: `HabitatType: Code[20]`, `ClimateControlEnabled: Boolean`, `MaxCreatureCapacity: Integer`, `SpeciesCompatibilityGroupCode: Code[20]`
- `ProgramSession.TableExt.al` (56041) — fields: `CreatureInteractionType: Code[20]`, `MaxVisitorGroup: Integer`, `SafetyBriefingRequired: Boolean`

**New Pattern B:** `FacilityType.EnumExt.al` (56003) — adds `NaturalHabitat`, `QuarantineZone`, `BreedingEnclosure`.

---

### WeltinaPatronAuctionManagement

**app.json:** Add NimbusCoreFoundation + NimbusExhibition.

**New Pattern A:** `RegistrationEntry.TableExt.al` (57040) — fields: `PatronClassification: Enum PatronClassification` (reusing Exhibition's enum), `ConservationPledgeAmount: Decimal`, `EthicalHarvestingCertified: Boolean`.

**New Pattern D:** `RegistrationValidator.EnumExt.al` (57070) + `CreatureSafetyValidator.Codeunit.al` (57071).

---

### WeltinaMultiHabitatManagement

**app.json:** Add NimbusCoreFoundation + NimbusExhibition.

**Fix lateral subscription** (Pattern C):
- Update `MigrationEventPublisher` (58004) to call `CrossHeroRelayEvents.OnCreatureMigrationHazardAlerted` instead of its own event
- Update `CreatureTransportSubscriber` (58006): subscribe to `Codeunit::CrossHeroRelayEvents` `OnCreatureTransportNotified` instead of `Codeunit::CreatureTransportIntegrationEvents`
- Remove `using Nubimancy.MysticalRoute.Integration`

**New Pattern A:**
- `City.TableExt.al` (58040, via Core dep) — fields: `ConservationPriorityZone: Boolean`, `HabitatCorridorActive: Boolean`, `BiodiversityRating: Integer`
- `ConservationContext.TableExt.al` (58041, via Exhibition dep) — fields: `CreatureDensityScore: Decimal`, `BiodiversityIndex: Decimal`, `WildfireRiskLevel: Option`

**New Pattern B:** `ProjectStatus.EnumExt.al` (58002) — adds `ConservationImpactAssessment`, `WildlifeRescueActive`.

---

### DelyraMultiplanarWorkCenters

**app.json:** Add NimbusCoreFoundation + NimbusManufacturing.

**New Pattern A:**
- `QualityCheckpoint.TableExt.al` (59040) — fields: `DimensionalStabilityRequired: Boolean`, `TemporalAccelerationFactor: Decimal`, `PlanarAnchorCode: Code[20]`
- `CustomOrderSpecification.TableExt.al` (59041) — fields: `DimensionalPlaneRequirement: Code[20]`, `TemporalAnchorCode: Code[20]`, `TimeStreamSyncRequired: Boolean`

**New Pattern B:** `QualityCheckType.EnumExt.al` (59030) — adds TemporalStabilityTest, DimensionalResonanceCheck, PlanarAlignmentVerify.

**New Pattern D:** `CustomOrderProcessor.EnumExt.al` (59070) + `DimensionalStabilityProcessor.Codeunit.al` (59071).

---

### DelyraEnchantmentRefreshServices

**app.json:** Add NimbusCoreFoundation + NimbusManufacturing.

**Existing lateral subscriptions:** Keep numeric IDs for 57799 (Weltina), 62799 (Thorin), 51006 (Bran) — these are correct unidirectional loose coupling.

**New Pattern A:**
- `QualityMeasurement.TableExt.al` (60040) — fields: `EnchantmentPotencyLevel: Decimal`, `MaterialDecayRate: Decimal`, `HazardClassification: Code[10]`
- `CustomOrder.TableExt.al` (60041) — fields: `EnchantmentRefreshRequired: Boolean`, `RefreshComplexityTier: Integer`, `TemporalStabilityVerified: Boolean`

**New Pattern D:** `CustomOrderProcessor.EnumExt.al` (60070) + `EnchantmentRefreshProcessor.Codeunit.al` (60071).

---

### DelyraPortalShopManagement

**app.json:** Add NimbusCoreFoundation + NimbusManufacturing.

**New Pattern A:**
- `RetailLocationProfile.TableExt.al` (61040) — fields: `PortalGatewayCode: Code[20]`, `DimensionalAccessEnabled: Boolean`, `CrossLocationInventorySync: Boolean`
- `CustomOrder.TableExt.al` (61041) — fields: `PortalDeliveryAvailable: Boolean`, `CrossLocationPickupEnabled: Boolean`, `PreferredPickupPortalCode: Code[20]`

**New Pattern B:** `DemandPattern.EnumExt.al` (61060) — adds `PortalRushOrder`, `CrossDimensionalStanding`.

**New Pattern D:** `CustomOrderProcessor.EnumExt.al` (61070) + `PortalDeliveryProcessor.Codeunit.al` (61071).

---

### ThorinDwarvenAleQualityTracking

**app.json:** Add NimbusCoreFoundation + NimbusSupply.

**New Pattern A:**
- `ShipmentLine.TableExt.al` (62040) — fields: `AleGrade`, `PreservationExpiryDate`, `OptimalDeliveryWindowEnd`
- `WarehouseZone.TableExt.al` (62041) — fields: `TemperatureZoneCode: Code[10]`, `PreservationEnchantmentActive: Boolean`, `MaxAleStackHeight: Integer`

**New Pattern B:** `ShipmentStatus.EnumExt.al` (62003) — adds PreservationAlert, TemperatureBreached.

**New Pattern D:** `CargoSpecialHandler.EnumExt.al` (62070) + `AlePreservationHandler.Codeunit.al` (62071).

---

### ThorinTavernNetworkRelationshipManagement

**app.json:** Add NimbusCoreFoundation + NimbusSupply.

**New Pattern A:**
- `RouteHeader.TableExt.al` (63040) — fields: `CaskwardenHubCode: Code[20]`, `TavernNetworkCode: Code[20]`, `PreservationRouteOptimized: Boolean`
- `City.TableExt.al` (63041, via Core dep) — fields: `TavernDensity: Integer`, `AleMarketTier: Option Standard,Premium,Luxury`

**New Pattern B:** `LocationType.EnumExt.al` (63001) — adds `CaskwardenHub`, `TavernDistributionPoint`.

---

### ThorinCommunityEventOrchestration

**app.json:** Add NimbusCoreFoundation + NimbusSupply.

**New Pattern A:** `RouteHeader.TableExt.al` (64040) — fields: `EventCode: Code[20]`, `SharedConvoyEnabled: Boolean`, `CrossGuildCoordinated: Boolean`, `CollaboratingGuildCode: Code[20]`.

**New Pattern B:** `TransportMode.EnumExt.al` (64002) — adds `SharedGuildConvoy`, `FestivalSupportCaravan`.

---

## 5. Summary Checklist

| Work item | Pattern | Affects |
|-----------|---------|---------|
| Add `CrossHeroRelayEvents` (80060) to NimbusCoreFoundation | C | Core |
| Add `ICargoSpecialHandler` + `CargoSpecialHandler` enum to NimbusSupply | D | Supply |
| Add `IEventRegistrationValidator` + `RegistrationValidator` enum to NimbusExhibition | D | Exhibition |
| Add `ICustomOrderProcessor` + `CustomOrderProcessor` enum to NimbusManufacturing | D | Manufacturing |
| Add Core dep to NimbusManufacturing app.json | — | Manufacturing |
| Add Core + Supply deps to all 3 Bran PTEs; add Core + Exhibition to all 3 Rini; add Core + Exhibition to all 3 Weltina; add Core + Manufacturing to all 3 Delyra; add Core + Supply to all 3 Thorin | — | 15 hero PTEs |
| Fix Bran lateral: update `CreatureTransportPublisher`, retire `CreatureTransportIntegrationEvents`, update `MigrationAlertSubscriber` | C | BranMysticalRoutePlanning |
| Fix Weltina lateral: update `MigrationEventPublisher`, update `CreatureTransportSubscriber` | C | WeltinaMultiHabitatManagement |
| Convert `LivingCargoShipmentSubscriber` numeric 81799 → `Codeunit::IntegrationEvents` | A prep | BranMysticalRoutePlanning |
| Add TableExtension(s) per hero PTE | A | 15 hero PTEs |
| Add EnumExtension(s) per hero PTE | B | 15 hero PTEs |
| Add `CargoSpecialHandler` EnumExt + implementation in BranMysticalRoutePlanning + ThorinDwarvenAleQualityTracking | D | 2 PTEs |
| Add `RegistrationValidator` EnumExt + implementation in RiniDimensionalTournamentBrackets + WeltinaPatronAuctionManagement | D | 2 PTEs |
| Add `CustomOrderProcessor` EnumExt + implementation in all 3 Delyra PTEs | D | 3 PTEs |
