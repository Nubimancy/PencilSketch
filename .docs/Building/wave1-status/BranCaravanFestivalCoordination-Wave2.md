# BranCaravanFestivalCoordination — Wave 2 Implementation Status

**Date:** 2026-02-23
**Extension:** BranCaravanFestivalCoordination (object range 52,000–52,799)
**Tasks Completed:** GAP-022

---

## GAP-022 — Hero Diplomatic Status Consumption in Customs Processing Engine

**Status:** Complete

**Gap:** No modelling of hero/diplomatic status as a variable that affects customs processing speed or border access.

**Dependency resolved:** GAP-008 (Wave 1, NimbusCoreFoundation) — which built:
- `enum 80045 HeroDiplomaticStatusLevel` — six status levels: Unknown, Unrecognised, Tolerated, Recognised, Neutral, FriendlyAlly, FullAmbassador
- `table 80054 HeroDiplomaticStatus` — keyed by (HeroCode, KingdomCode); stores Status, NeutralStatus, RecognisedSince, Notes

**Files Created** (`src/Customs/`):

| File | Object | ID |
|------|--------|----|
| `CustomsProcessingEngine.Codeunit.al` | codeunit 52042 CustomsProcessingEngine | 52042 |
| `CustomsClearanceStatusExt.TableExt.al` | tableextension 52022 CustomsClearanceStatusExt extends "Cultural Compliance Rule" | 52022 |

---

### CustomsProcessingEngine (codeunit 52042)

**Namespace:** `Nubimancy.CaravanFestival.Customs`

**Purpose:** Reads `HeroDiplomaticStatus` (table 80054) for a hero/kingdom pair and applies a processing-time multiplier to base customs delay hours. Also enforces hard border-access eligibility (Unrecognised status is a block).

**Public procedures:**

| Procedure | Signature | Purpose |
|-----------|-----------|---------|
| `ComputeProcessingHours` | `(HeroCode, KingdomCode, BaseHours, var DiplomaticStatus) → Decimal` | Core computation — looks up status, applies multiplier, raises integration event, returns adjusted hours |
| `EvaluateBorderAccessEligibility` | `(HeroCode, KingdomCode) → Boolean` | Hard eligibility check — errors on Unrecognised status, returns true otherwise |
| `GetStatusMultiplier` | `(DiplomaticStatus) → Decimal` | Converts status enum to multiplier Decimal; callable independently |
| `ApplyDiplomaticStatusToRule` | `(HeroCode, var ComplianceRule, Modify)` | Convenience wrapper — reads the rule's `CustomsDelayDays`, converts to hours, calls `ComputeProcessingHours`, writes result to ext fields on the rule |

**Multiplier schedule:**

| Status | Multiplier | Effect |
|--------|-----------|--------|
| FullAmbassador | 0.10 | 90% reduction — near-instant diplomatic lane |
| FriendlyAlly | 0.25 | 75% reduction |
| Neutral | 0.50 | 50% reduction |
| Recognised | 0.75 | 25% reduction |
| Tolerated | 1.00 | No adjustment — standard queue |
| Unrecognised | 2.00 | Double time — extra scrutiny; also a hard access block |
| Unknown / no record | 1.50 | Elevated scrutiny — status not verified |

**NeutralStatus promotion logic:** If `HeroDiplomaticStatus.NeutralStatus = true` and the stored enum level is below `Neutral`, the engine promotes the effective status to `Neutral` for multiplier calculation. This mirrors the semantic documented on the `NeutralStatus` field in table 80054 ("enables passage through contested territories").

**Integration event:**

```al
[IntegrationEvent(false, false)]
procedure OnAfterComputeCustomsProcessingTime(
    HeroCode: Code[20]; KingdomCode: Code[10];
    DiplomaticStatus: Enum HeroDiplomaticStatusLevel;
    BaseProcessingHours: Decimal; StatusMultiplier: Decimal;
    var AdjustedProcessingHours: Decimal; var IsHandled: Boolean)
```

Subscribers can use this event to:
- Update shipment ETAs when processing hours change
- Post diplomatic surcharges to `RouteProfitability` records
- Send notifications to logistics coordinators
- Override the final `AdjustedProcessingHours` for custom scenarios

**Telemetry:** When no `HeroDiplomaticStatus` record exists for a hero/kingdom pair, the engine logs a `Normal`-verbosity telemetry message (`0000GAP022-01`) and proceeds with `Unknown` status (1.50x multiplier) rather than erroring.

---

### CustomsClearanceStatusExt (tableextension 52022)

**Namespace:** `Nubimancy.CaravanFestival.Customs`

**Extends:** `Cultural Compliance Rule` (table 52010, same extension)

**Fields added:**

| Field ID | Name | Type | Purpose |
|----------|------|------|---------|
| 200 | `DiplomaticStatusCode` | `Text[50]` | Stores the resolved diplomatic status label (e.g. "FriendlyAlly") for display and audit; Editable = false |
| 201 | `ComputedProcessingHours` | `Decimal` | Adjusted processing time in hours after multiplier; Editable = false; MinValue = 0 |

**Design rationale:** The `CulturalComplianceRule` table (52010) is the existing record that carries customs parameters per kingdom (`CustomsClearanceRequired`, `CustomsFee`, `CustomsDelayDays`). Extending it with diplomatic output fields keeps all customs context in one record and allows `CulturalComplianceMonitor` (page 52010) to surface the effective processing time alongside the base delay — without requiring a new standalone entity. The fields are read-only in the UI; they are populated exclusively by `CustomsProcessingEngine.ApplyDiplomaticStatusToRule`.

---

## ID Allocation Summary

| Object | ID | Type |
|--------|----|------|
| CustomsProcessingEngine | 52042 | codeunit |
| CustomsClearanceStatusExt | 52022 | tableextension |

Wave 1 allocated IDs up to 52041 (codeunits). ID 52042 is the next sequential codeunit ID in the available range.
TableExtension 52022 is next after 52020 (TransferHeaderProfitExt); 52021 is not in use by any tableextension.

No existing object IDs were modified or deleted. Both IDs are within the allocated 52,000–52,799 range and do not collide with any Wave 1 blocks (Tables 52050–52061, Enums 52008–52011, Codeunits 52040–52041, Pages 52050–52064).

---

## Design Decisions

1. **No new standalone table.** The gap spec says to extend "the customs clearance record." There is no standalone clearance entity in the extension — `CulturalComplianceRule` is the per-kingdom customs record. Adding fields to it via a tableextension is the cleanest pattern and avoids an unnecessary new table.

2. **Base hours conversion.** `CustomsDelayDays × 8` converts to working hours (8h/day). This constant is documented in the codeunit comment and is the same convention used across the Nubimancy project.

3. **Access eligibility gate.** Only `Unrecognised` is a hard block. `Unknown` (no record found) receives elevated scrutiny hours but is not blocked, because an unknown status may represent a new diplomatic relationship not yet recorded rather than a known hostile standing.

4. **Integration event placement.** The event is published from the core computation path (`ComputeProcessingHours`) rather than from `ApplyDiplomaticStatusToRule`, so any caller that computes hours directly also benefits from the event — including callers that do not use the convenience wrapper.

5. **`IsHandled` on the event.** Included on `OnAfterComputeCustomsProcessingTime` per the established pattern in the codebase (see `IntegrationEvents.Codeunit.al` in the Integration module). A subscriber that fully overrides processing can set `IsHandled = true` to signal intent.

---

## Known Limitations / Future Work

- `ApplyDiplomaticStatusToRule` writes to fields on `CulturalComplianceRule`. If a logistics coordinator calls this for every compliance rule in a kingdom, the rule records will be updated with the current hero's status. This is appropriate for a single-hero scenario; multi-hero concurrent operations would require a per-shipment or per-crossing record rather than writing to the rule table. A future task could introduce a `CustomsClearanceCrossing` table to record per-event outcomes.
- `DiplomaticStatusCode` stores the formatted enum label as `Text[50]`. A stronger approach would store the integer ordinal or use a Code field with a TableRelation to a status lookup table — deferred until the pattern is validated across more heroes.
- The integration event exposes `var AdjustedProcessingHours` allowing subscribers to override the computed value. The `IsHandled` parameter does not currently gate anything in the caller (the event is raised after computation completes). A future iteration should check `IsHandled` to skip a default post-processing step if one is introduced.
