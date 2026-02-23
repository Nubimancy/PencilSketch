# BranArcaneScrollProcessing — Wave 2 Status Report

**Date:** 2026-02-23
**Tasks:** GAP-004, GAP-023
**Extension range:** 51000-51799 (BranArcaneScrollProcessing), 60000-60799 (DelyraEnchantmentRefreshServices subscriber)

---

## GAP-004 — Hazardous Cargo Warding Order (Bran to Delyra)

**Status: Complete**

### Summary

Adds the publisher side in BranArcaneScrollProcessing and a new subscriber codeunit in DelyraEnchantmentRefreshServices so that confirming a magical-cargo shipment automatically queues a warding job in Delyra's inbound service request workflow.

### New Files

#### BranArcaneScrollProcessing

| File | Object | ID | Notes |
|------|--------|----|-------|
| `src/Integration/ShipmentHeaderWardingExt.TableExt.al` | tableextension `ShipmentHeaderWardingExt` | 51004 | Extends `Sales Shipment Header` with `PTEWardingRequired`, `PTECargoClassification`, `PTEWardingOrderNo`, `PTEWardingRequestedDate` |
| `src/Integration/WardingOrderPublisher.Codeunit.al` | codeunit `WardingOrderPublisher` | 51006 | Publishes `OnHazardousCargoShipmentConfirmed(ShipmentNo, CargoClassification, DepartureDate, CustomerNo)` and stamps warding fields on the shipment header |

#### DelyraEnchantmentRefreshServices

| File | Object | ID | Notes |
|------|--------|----|-------|
| `src/Integration/Inbound/HazardousCargoWardingSubscriber.Codeunit.al` | codeunit `HazardousCargoWardingSubscriber` | 60041 | Subscribes to `WardingOrderPublisher.OnHazardousCargoShipmentConfirmed` (codeunit 51006); creates `InboundServiceRequest` with `ServiceType = HazardousCargoWarding`, `SourceHero = 'Bran'`, deduplicates by `SourceRecordID` + open-status filter |

### Integration Event Contract

```
publisher:  codeunit 51006 WardingOrderPublisher (BranArcaneScrollProcessing)
event:      OnHazardousCargoShipmentConfirmed
parameters: ShipmentNo: Code[20]; CargoClassification: Text[50]; DepartureDate: Date; CustomerNo: Code[20]

subscriber: codeunit 60041 HazardousCargoWardingSubscriber (DelyraEnchantmentRefreshServices)
creates:    InboundServiceRequest (table 60033) with ServiceType = HazardousCargoWarding
```

### Design Decisions

- `WardingOrderPublisher.PublishIfWardingRequired()` reads `PTEWardingRequired` from the shipment header. The flag is set upstream during scroll order processing — this keeps the publisher stateless and testable.
- `HazardousCargoWardingSubscriber` is a new codeunit (60041) rather than adding a procedure to the existing `InboundServiceRequestSubscriber` (60040) because Wave 2 policy is new files only; no existing files are overwritten.
- Cargo classification and customer no. are stored in the generic `Notes` field on `InboundServiceRequest` because the table's typed columns (40-42) are barrel-specific. A future wave can add cargo-specific columns if Delyra's team needs structured data there.
- `PTEWardingOrderNo` on the shipment header is reserved for write-back by Delyra's team once they create a Refresh Order from the inbound request.

---

## GAP-023 — Nearest-Squad Routing Logic (SquadProximityRouter)

**Status: Complete**

### Summary

Adds a `SquadProximityRouter` codeunit to BranArcaneScrollProcessing that scores all active `CaravanSquad` records by proximity to the scroll order's origin realm, assigns the closest squad, and writes a full evaluation log to `SquadRoutingLog` for traceability.

### New Files

#### BranArcaneScrollProcessing

| File | Object | ID | Notes |
|------|--------|----|-------|
| `src/ScrollOrder/SquadRoutingLog.Table.al` | table `SquadRoutingLog` | 51007 | One row per squad per routing run: `ScrollOrderEntryNo`, `EvaluatedSquadNo`, `ProximityScore`, `Assigned`, `RoutingDateTime`, `RoutedByUserID` |
| `src/ScrollOrder/ScrollOrderSquadExt.TableExt.al` | tableextension `ScrollOrderSquadExt` | 51005 | Extends `ScrollOrder` with `PTEAssignedSquadNo`, `PTEAssignedSquadName`, `PTERoutingScore`, `PTERoutingDateTime` |
| `src/ScrollOrder/SquadProximityRouter.Codeunit.al` | codeunit `SquadProximityRouter` | 51007 | Routing algorithm, Levenshtein-based proximity scoring, log management, `OnBeforeCalculateProximityScore` integration event |

### Algorithm

The `SquadProximityRouter.RouteOrder()` procedure:

1. Filters `CaravanSquad` to `Active = true`; raises an error if none exist.
2. Iterates all active squads, calling `OnBeforeCalculateProximityScore` to allow hook-in of a geographic engine.
3. Default scoring: if `BaseLocationCode` is found within `SourceRealm` (case-insensitive substring), score = 0 (squad is local to the origin). Otherwise, score = Levenshtein edit distance between the first 10 chars of each string. Lower scores indicate closer proximity.
4. Selects the squad with the lowest score; writes `SquadRoutingLog` rows for all evaluated squads.
5. Stamps `PTEAssignedSquadNo`, `PTEAssignedSquadName`, `PTERoutingScore`, and `PTERoutingDateTime` onto the scroll order.

The Levenshtein algorithm is implemented as a drop-in placeholder until geographic coordinate data is modelled (no location coordinates exist in the current data model). The `OnBeforeCalculateProximityScore` event allows a Wave 3 developer to replace it with a real distance engine without modifying this file.

### Integration Event Contract

```
publisher:  codeunit 51007 SquadProximityRouter (BranArcaneScrollProcessing)
event:      OnBeforeCalculateProximityScore
parameters: SourceRealm: Text[100]; CaravanSquad: Record CaravanSquad; var Score: Decimal; var IsHandled: Boolean
use:        Set Score and IsHandled := true to bypass the default Levenshtein scoring
```

### Design Decisions

- `SquadRoutingLog` is in the `ScrollOrder` folder because it logs scroll order routing decisions; it is not a squad-management entity.
- Re-routing is permitted: if a scroll order already has an assigned squad, the router warns (not errors), clears previous log rows, and re-evaluates. This supports manual re-routing workflows.
- `RoutedByUserID` is captured in the log for audit purposes.
- The `ScrollOrderSquadExt` uses `PTEAssignedSquadName` (snapshot) in addition to `PTEAssignedSquadNo` so that historical routing records remain readable even if a squad is renamed later.

---

## Object ID Summary

### BranArcaneScrollProcessing (51000-51799)

| ID | Type | Object |
|----|------|--------|
| 51004 | tableextension | `ShipmentHeaderWardingExt` |
| 51005 | tableextension | `ScrollOrderSquadExt` |
| 51006 | codeunit | `WardingOrderPublisher` |
| 51007 | table | `SquadRoutingLog` |
| 51007 | codeunit | `SquadProximityRouter` |

> Note: Table 51007 and codeunit 51007 share the same numeric ID. This is valid in AL — object IDs are scoped per object type, so there is no conflict.

### DelyraEnchantmentRefreshServices (60000-60799)

| ID | Type | Object |
|----|------|--------|
| 60041 | codeunit | `HazardousCargoWardingSubscriber` |

---

## Wave 1 Dependencies Consumed

- `CaravanSquad` (table 50018, BranMysticalRoutePlanning) — referenced via `TableRelation` in `SquadRoutingLog` and `ScrollOrderSquadExt`; iterated in `SquadProximityRouter.RouteOrder()`
- `CaravanSquadMember` (table 50019, BranMysticalRoutePlanning) — not directly referenced; squad membership is accessed through `CaravanSquad` when needed
- `InboundServiceRequest` (table 60033, DelyraEnchantmentRefreshServices) — created by `HazardousCargoWardingSubscriber`
- `InboundServiceRequestType.HazardousCargoWarding` (enum value 3, DelyraEnchantmentRefreshServices) — used as `ServiceType` in the new subscriber

---

## Files Not Modified

No existing files were modified. All changes are additive new files only.
