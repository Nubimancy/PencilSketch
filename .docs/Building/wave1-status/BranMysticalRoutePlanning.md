# BranMysticalRoutePlanning — Wave 1 Build Status

**Date:** 2026-02-23
**Agent:** Claude Sonnet 4.6
**Tasks Implemented:** GAP-005, GAP-006, GAP-008, GAP-021, GAP-024, GAP-044

---

## GAP-005 — Living-Cargo Creature Transport Integration (P1, Cross-Hero)

**Status:** Complete

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Integration/CreatureTransportIntegrationEvents.Codeunit.al` | codeunit 50025 | Integration event contract |
| `src/Integration/CreatureTransportPublisher.Codeunit.al` | codeunit 50024 | Publisher — calls OnLivingCargoShipmentBooked |

**Files created in WeltinaMultiHabitatManagement:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Integration/CreatureTransportCareStatus.Enum.al` | enum 58013 | Care preparation status enum |
| `src/Integration/CreatureTransportRequest.Table.al` | table 58023 | Inbound transport request table |
| `src/Integration/CreatureTransportSubscriber.Codeunit.al` | codeunit 58006 | Event subscriber — creates CreatureTransportRequest |
| `src/Integration/CreatureTransportRequestList.Page.al` | page 58024 | Warden team list page |

**Notes:**
- Event contract lives in BranMysticalRoutePlanning (namespace `Nubimancy.MysticalRoute.Integration`) so Weltina's extension takes a one-way dependency on Bran's extension.
- `CreatureTransportSubscriber` deduplicates by checking SourceShipmentNo before inserting.
- `CreatureTransportPublisher.NotifyLivingCargoBooked()` is the call site — calling code in the shipment booking workflow must invoke this when a living-cargo line is confirmed.
- Number generation in subscriber uses a simple count-based approach; replace with NoSeriesMgt in a production polish pass.

---

## GAP-006 — CaravanSquad Entity (P2, New Entity)

**Status:** Complete

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Squad/CaravanSquad.Table.al` | table 50018 | Squad master table |
| `src/Squad/CaravanSquadMember.Table.al` | table 50019 | Squad member junction table |
| `src/Squad/CaravanSquadCard.Page.al` | page 50030 | Card page with members FactBox |
| `src/Squad/CaravanSquadList.Page.al` | page 50031 | List page with active/inactive styling |
| `src/Squad/CaravanSquadMembersSubpage.Page.al` | page 50032 | ListPart embedded in Squad Card |
| `src/Squad/RouteHeaderSquadExt.TableExt.al` | tableextension 50028 | Adds PTESquadNo to NimbusSupply RouteHeader |

**Notes:**
- `RouteHeaderSquadExt` extends `table 81010 RouteHeader` in NimbusSupply using the PTE field prefix convention.
- `CaptainMemberNo` filters by `CaptainGuildCode` so the lookup shows only members from the selected guild.
- GAP-023 (SquadProximityRouter) and GAP-043 (ShipmentGuardAssignment) reference CaravanSquad — both can now proceed.

---

## GAP-008 — Contested Route Type, DualKingdomPermit, and Hero Diplomatic Status (P2, New Entity)

**Status:** Complete

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Contested/ContestedRouteType.Enum.al` | enum 50013 | Route classification enum (Contested, DisputedBorder, etc.) |
| `src/Contested/DualKingdomPermitStatus.Enum.al` | enum 50014 | Permit status enum |
| `src/Contested/DualKingdomPermit.Table.al` | table 50020 | Permit table linked to RouteHeader and two Country/Region records |
| `src/Contested/DualKingdomPermitList.Page.al` | page 50033 | List page with status styling |

**Files created in NimbusCoreFoundation:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Hero/HeroDiplomaticStatusLevel.Enum.al` | enum 80045 | Diplomatic level enum |
| `src/Hero/HeroDiplomaticStatus.Table.al` | table 80054 | Hero × Kingdom diplomatic standing table |
| `src/Hero/HeroDiplomaticStatusList.Page.al` | page 80054 | Administration list page |

**Notes:**
- No existing HeroProfile table was found in NimbusCoreFoundation; a standalone `HeroDiplomaticStatus` table was created rather than a tableextension. The task's suggested `HeroProfileDiplomaticExt` tableextension was omitted because there is nothing to extend.
- `DualKingdomPermit` references `Country/Region` (BC native) for KingdomACode and KingdomBCode.
- The `DiplomaticStatusRequired` field on `DualKingdomPermit` stores a status code that calling code in GAP-022 (CustomsProcessingEngine) will compare against `HeroDiplomaticStatus.Status`.
- GAP-022 (CustomsProcessingEngine in BranCaravanFestivalCoordination) is unblocked by this change.

---

## GAP-021 — BanditActivityReport and RouteHazardMonitor (P3, New Workflow)

**Status:** Complete

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Threat/ThreatSeverity.Enum.al` | enum 50015 | Low / Moderate / High / Critical |
| `src/Threat/BanditActivityReport.Table.al` | table 50021 | Threat intelligence report table |
| `src/Threat/RouteHazardMonitor.Codeunit.al` | codeunit 50026 | Cross-references reports against route segments |
| `src/Threat/BanditActivityReportList.Page.al` | page 50034 | Intelligence officer list page with actions |

**Notes:**
- `ThreatSeverity` enum is shared by both `BanditActivityReport` and `WeatherObservation` (GAP-044) — it lives in the Threat namespace but is reused by the Weather namespace via using.
- `RouteHazardMonitor.CheckRouteForHazards()` fires `OnAlternativeRouteRequired` integration event for High/Critical threats. Route planning workspace should subscribe to this for UI prompts.
- `RouteHazardMonitor.ResolveSegmentThreats()` bulk-resolves all active reports for a segment (e.g., after a military patrol report).

---

## GAP-024 — Rush Delivery Mode (P3, New Workflow)

**Status:** Complete

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Rush/RushPricingTierEnum.Enum.al` | enum 50016 | Standard / Express / Priority / Emergency |
| `src/Rush/RushPricingTier.Table.al` | table 50022 | Tier configuration (surcharge %, max hours, portal priority) |
| `src/Rush/ShipmentHeaderRushExt.TableExt.al` | tableextension 50029 | Adds rush fields to NimbusSupply ShipmentHeader (table 81020) |
| `src/Rush/ExpediteShipment.Codeunit.al` | codeunit 50027 | Sets rush flag, calculates surcharge, records step-skipping |
| `src/Rush/RushPricingTierList.Page.al` | page 50035 | Administration list for configuring tiers |

**Notes:**
- `ShipmentHeaderRushExt` fields use PTE prefix per conventions: `PTERushDelivery`, `PTERushPricingTierCode`, `PTERushSurchargeAmount`, `PTEOptionalSafetyChecksSkipped`, `PTEExpeditedDateTime`.
- `ExpediteShipment.Expedite()` reads `TotalCost` from `ShipmentHeader` (field 51 in NimbusSupply) to calculate the surcharge amount.
- Safety step skipping is controlled by `SkipOptionalSafetyChecks` on `RushPricingTier`, making it configurable per tier rather than hard-coded.
- Individual workflow steps must check `PTEOptionalSafetyChecksSkipped` before enforcing non-mandatory checks.

---

## GAP-044 — WeatherObservation Table Replacing Single Status Flag (P4, Enhancement)

**Status:** Complete

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Weather/WeatherConditionType.Enum.al` | enum 50017 | Clear / Rain / Storm / MagicalDisruption / ExtremeCold / ArcaneWinds / Fog |
| `src/Weather/WeatherObservation.Table.al` | table 50023 | Event-driven weather observation per route segment |
| `src/Weather/WeatherObservationList.Page.al` | page 50036 | Administrative list with resolve action |
| `src/Weather/WeatherObservationFactBox.Page.al` | page 50037 | ListPart FactBox for embedding on Route Card |

**Notes:**
- `WeatherObservation` reuses the `ThreatSeverity` enum from GAP-021 rather than duplicating severity values. The using directive in the namespace imports from `Nubimancy.MysticalRoute.Threat`.
- The key `ActiveWeatherKey (Resolved, RouteSegmentRouteCode, RouteSegmentNo)` is optimised for the FactBox filter pattern `Resolved = false, RouteCode = X`.
- Existing single weather-status flags on route/segment records are not removed; those are pre-existing fields outside the scope of this task. The new table is additive. A follow-up clean-up task (post-validation) should migrate existing flag data to WeatherObservation records and then deprecate the flags.
- `WeatherObservationFactBox` is ready to be added to `RouteCard.Page.al` in NimbusSupply using a pageextension with `SubPageLink = RouteSegmentRouteCode = field(Code)` and an `IsEmpty()/Resolved = false` filter.

---

## Object ID Summary

### BranMysticalRoutePlanning (range 50000-50799)

New objects added by this wave (IDs 50013-50037):

| ID | Type | Name |
|----|------|------|
| 50013 | enum | ContestedRouteType |
| 50014 | enum | DualKingdomPermitStatus |
| 50015 | enum | ThreatSeverity |
| 50016 | enum | RushPricingTierEnum |
| 50017 | enum | WeatherConditionType |
| 50018 | table | CaravanSquad |
| 50019 | table | CaravanSquadMember |
| 50020 | table | DualKingdomPermit |
| 50021 | table | BanditActivityReport |
| 50022 | table | RushPricingTier |
| 50023 | table | WeatherObservation |
| 50024 | codeunit | CreatureTransportPublisher |
| 50025 | codeunit | CreatureTransportIntegrationEvents |
| 50026 | codeunit | RouteHazardMonitor |
| 50027 | codeunit | ExpediteShipment |
| 50028 | tableextension | RouteHeaderSquadExt |
| 50029 | tableextension | ShipmentHeaderRushExt |
| 50030 | page | CaravanSquadCard |
| 50031 | page | CaravanSquadList |
| 50032 | page | CaravanSquadMembersSubpage |
| 50033 | page | DualKingdomPermitList |
| 50034 | page | BanditActivityReportList |
| 50035 | page | RushPricingTierList |
| 50036 | page | WeatherObservationList |
| 50037 | page | WeatherObservationFactBox |

### WeltinaMultiHabitatManagement (range 58000-58799)

New objects added by this wave:

| ID | Type | Name |
|----|------|------|
| 58013 | enum | CreatureTransportCareStatus |
| 58023 | table | CreatureTransportRequest |
| 58006 | codeunit | CreatureTransportSubscriber |
| 58024 | page | CreatureTransportRequestList |

### NimbusCoreFoundation (range 80000-80799)

New objects added by this wave:

| ID | Type | Name |
|----|------|------|
| 80045 | enum | HeroDiplomaticStatusLevel |
| 80054 | table | HeroDiplomaticStatus |
| 80054 | page | HeroDiplomaticStatusList |

---

## Known Issues / Follow-up Required

1. **GAP-006 CardPageId reference**: `CaravanSquadList` uses `CardPageId = CaravanSquadCard` — verify this compiles correctly by confirming `CaravanSquadCard` resolves in the page reference.

2. **GAP-008 HeroDiplomaticStatus page ID**: Both `table 80054` and `page 80054` use the same numeric ID. In BC, tables and pages have separate ID namespaces, so this is valid, but it may be confusing. Consider renumbering the page to 80055 during a review pass if the naming overlap is an issue.

3. **GAP-005 Subscriber number generation**: The `GenerateRequestNo()` procedure in `CreatureTransportSubscriber` uses a basic count-based approach. This should be replaced with BC's `NoSeriesMgt` pattern using a number series configured in setup before production use.

4. **GAP-021 ThreatSeverity shared reference**: `WeatherObservation` (GAP-044) references `ThreatSeverity` from the Threat namespace. A using directive `using Nubimancy.MysticalRoute.Threat;` is required in the Weather namespace files.

5. **GAP-044 Existing flag migration**: Existing weather status flags on pre-existing route/segment tables remain. A migration codeunit should be created post-validation to move existing flag data into WeatherObservation records.

6. **GAP-024 Calling convention**: `ExpediteShipment.Expedite()` must be called from shipment confirmation workflow code. That wiring is not yet in place and requires a follow-up pageextension or action on the ShipmentCard page.
