# BranMysticalRoutePlanning — Wave 2 Build Status

**Date:** 2026-02-23
**Agent:** Claude Sonnet 4.6
**Tasks Implemented:** GAP-043, GAP-045

---

## GAP-043 — ShipmentGuardAssignment (P4, Enhancement)

**Status:** Complete

**Gap:** No armed guard assignment or magical defense tracking per shipment.

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Guard/MagicalDefenseType.Enum.al` | enum 50018 | Defense type classification enum |
| `src/Guard/ShipmentGuardAssignment.Table.al` | table 50024 | Guard assignment table linked to ShipmentHeader and CaravanSquad |
| `src/Guard/ShipmentGuardAssignmentSubpage.Page.al` | page 50038 | ListPart subpage for embedding on shipment card |

**Design decisions:**

- `MagicalDefenseType` enum (50018) carries six values — `None`, `ArcaneShield`, `WardingRune`, `BindingCircle`, `CurseDeflection`, `InvisibilityCloak` — exactly as specified in the worklist. It is `Extensible = true` to allow future additions.
- `ShipmentGuardAssignment` (table 50024) links to:
  - `"Shipment Header".No.` from `Nubimancy.Supply.Logistics` — the primary shipment entity.
  - `Guild.Code` and `"Guild Member"."Member No."` from `Nubimancy.CoreFoundation.Guild` — the personnel record.
  - `CaravanSquad.SquadNo` from `Nubimancy.MysticalRoute.Squad` — optional squad traceability field so the squad that provided the guard complement is documented. This is the direct dependency on GAP-006.
- PK is `AssignmentNo` (Code[20]) — a natural business key. Secondary indexes on `ShipmentNo`, `GuildCode/GuildMemberNo`, and `SquadNo` support the most common query patterns (per-shipment view, per-guard history, per-squad audit).
- `ShipmentGuardAssignmentSubpage` (page 50038) is `PageType = ListPart` and `UsageCategory = None`. It is intended to be embedded on a shipment card via `SubPageLink = ShipmentNo = field(No.)`. No action buttons were added — the gap specification does not require any workflow on the subpage.
- Namespace: `Nubimancy.MysticalRoute.Guard` — a new Guard module folder parallel to Squad and Contested.

**Follow-up required:**

- A pageextension on the NimbusSupply ShipmentCard page is needed to surface `ShipmentGuardAssignmentSubpage` as a FactBox. That wiring is out of scope for this task.
- `AssignmentNo` currently has no number series. A `NoSeriesMgt`-based assignment should be wired into a setup codeunit before production use.

---

## GAP-045 — ContestedRouteLocation Named Entities (P4, Enhancement)

**Status:** Complete

**Gap:** Specific contested route locations (Ashen Marches, Coral Straits, etc.) are not modelled as named entities.

**Files created in BranMysticalRoutePlanning:**

| File | Object ID | Object Type |
|------|-----------|-------------|
| `src/Contested/ContestedRouteLocation.Table.al` | table 50025 | Named contested territory master table |
| `src/Contested/ContestedRouteLocationList.Page.al` | page 50039 | List page with active-conflict styling |
| `src/Contested/RouteSegmentContestedExt.TableExt.al` | tableextension 50030 | Adds PTEContestedLocationCode to RouteSegmentDetail |

**Design decisions:**

- `ContestedRouteLocation` (table 50025) is a master data entity. Each row represents one named contested territory. Fields include:
  - `KingdomACode` / `KingdomBCode` referencing `Country/Region` (BC native) — matching the pattern already used in `DualKingdomPermit`.
  - `ContestedRouteType` (enum 50013 from Wave 1) — reuses the GAP-008 classification rather than duplicating values.
  - `ActiveConflict` (Boolean) + `ConflictStartDate` (Date) — the two fields specified in the worklist gap description. Active conflict drives styling on the list page (red = Unfavorable, green = Favorable).
  - `RequiredPermitNo` referencing `DualKingdomPermit.PermitNo` — this is the explicit link to Wave 1's GAP-008 output. One permit can govern access to one contested location at a time. If a location has multiple governing permits over time, new records should be created.
  - `Notes` (Text[250]) for historical context or seasonal restriction detail.
- `LookupPageId` and `DrillDownPageId` both point to `ContestedRouteLocationList` — required because `RouteSegmentContestedExt` uses this table as a TableRelation target.
- `RouteSegmentContestedExt` (tableextension 50030) adds a single field `PTEContestedLocationCode` (Code[20]) to `RouteSegmentDetail` (table 50001 from the base extension). The PTE prefix is used because this is an extension field on a table owned within the same PTE — consistent with the convention applied to all other tableextension fields in this project. The `TableRelation` to `ContestedRouteLocation.LocationCode` provides a lookup from the route segment record.
- `ContestedRouteLocationList` (page 50039) uses `UsageCategory = Lists` so it appears in the role centre Tell Me / search and can be navigated to independently. Active-conflict rows are styled Unfavorable (red) to give route planners an immediate at-a-glance hazard signal.

**Follow-up required:**

- Route planning workflow code should check `RouteSegmentContestedExt.PTEContestedLocationCode` and, if populated, look up `ContestedRouteLocation.ActiveConflict` and `RequiredPermitNo` to raise warnings or block confirmations. This logic belongs in `AdvancedRouteCalculator` (codeunit 50001) and is not yet wired.
- The `ContestedRouteLocationList` page should be added to the `RoutePlanningActivities` Role Centre page (page 50011) as an action so logistics coordinators can navigate to the master list from their home screen.

---

## Object ID Summary — Wave 2

### BranMysticalRoutePlanning (range 50000-50799)

New objects added by Wave 2:

| ID | Type | Name | Gap |
|----|------|------|-----|
| 50018 | enum | MagicalDefenseType | GAP-043 |
| 50024 | table | ShipmentGuardAssignment | GAP-043 |
| 50025 | table | ContestedRouteLocation | GAP-045 |
| 50030 | tableextension | RouteSegmentContestedExt | GAP-045 |
| 50038 | page | ShipmentGuardAssignmentSubpage | GAP-043 |
| 50039 | page | ContestedRouteLocationList | GAP-045 |

### IDs now in use (cumulative through Wave 2)

**Tables:** 50000-50005, 50018-50025
**Codeunits:** 50000-50004, 50024-50027, 50799
**Pages:** 50000-50012, 50030-50039
**Enums:** 50000-50003, 50013-50018
**Tableextensions:** 50000-50002, 50028-50030
**Pageextensions:** 50000-50001

---

## Wave 1 Dependencies Consumed

| Wave 1 Object | Consumed By |
|---------------|-------------|
| table 50018 `CaravanSquad` | `ShipmentGuardAssignment.SquadNo` TableRelation |
| table 50019 `CaravanSquadMember` | Informational context only — guard lookup via GuildMember |
| enum 50013 `ContestedRouteType` | `ContestedRouteLocation.ContestedRouteType` field type |
| table 50020 `DualKingdomPermit` | `ContestedRouteLocation.RequiredPermitNo` TableRelation |
| page 50033 `DualKingdomPermitList` | Referenced as DrillDownPageId on DualKingdomPermit (existing) |
| table 50001 `RouteSegmentDetail` | Extended by `RouteSegmentContestedExt` tableextension |
