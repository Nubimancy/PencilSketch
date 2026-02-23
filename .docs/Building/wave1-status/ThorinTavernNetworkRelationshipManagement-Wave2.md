# ThorinTavernNetworkRelationshipManagement — Wave 2 Status Report

**Date:** 2026-02-23
**Extension:** ThorinTavernNetworkRelationshipManagement (63000-63799)
**Wave:** 2
**Tasks:** GAP-035, GAP-051

---

## GAP-035 — Storage Capacity Integration with Delivery Scheduling

**Gap:** Delivery scheduling was optimised for routes but tavern storage capacity was not enforced during order generation.

**Status:** Complete

### What Was Found

The `StorageCapacityBarrels` field already existed in the codebase before this wave:
- `src/Foundation/CustomerExt.TableExt.al` (tableextension 63000 `Customer-TavernProfile`) has `field(63003; PTEStorageCapacityBarrels; Decimal)` — the correct field for capacity-aware planning.
- `src/TavernProfile/Customer.TableExt.al` (tableextension 63000 `CustomerTavernExt`) has `field(63002; PTEStorageCapacity; Integer)` — a separate capacity field in a different extension namespace.

Because the field was already present, no new tableextension was needed. The implementation focuses on the `CapacityAwareDeliveryPlanner` codeunit.

### New Object

**`src/DeliverySchedule/CapacityAwareDeliveryPlanner.Codeunit.al`** — codeunit 63007

Key procedures:
- `CheckCapacityForTavern(TavernNo, var SplitSuggestion)` — scans all Open `ForwardDeliveryOrder` records for a tavern and returns TRUE if any exceed storage capacity, with a human-readable split suggestion text.
- `CheckOrderExceedsCapacity(var FwdOrder)` — checks a single order against capacity; returns Boolean.
- `CalcSplitQuantities(var FwdOrder, var FirstDeliveryQty, var SecondDeliveryQty)` — calculates the barrel split for a two-delivery plan: first delivery fills to capacity, second carries the remainder. Returns FALSE when no split is needed.
- `ValidateScheduleCapacity(var Schedule)` — raises a `Message` warning when saving a `TavernDeliverySchedule` whose `EstimatedBarrelsPerDelivery` exceeds the tavern's registered capacity.
- `GetStorageCapacity(TavernNo)` — reads `PTEStorageCapacityBarrels` from the `Customer` record (via Foundation namespace).

### Integration Notes

- The codeunit operates alongside the existing `DeliveryOrderGenerator` (codeunit 63005) — it does not replace or alter it. Callers invoke `CapacityAwareDeliveryPlanner` for validation before or after order generation.
- References `PTEStorageCapacityBarrels` from `Customer-TavernProfile` (Foundation namespace) via `using Nubimancy.TavernNetwork.Foundation`.
- Uses existing `ForwardDeliveryOrder` (table 63007) and `TavernDeliverySchedule` (table 63006) — no schema changes to those tables.

---

## GAP-051 — Premium Customer Allocation Priority

**Gap:** No collector or premium customer allocation tracking for rare brews. Premium customers should be processed before standard waitlist entries when limited edition units are assigned.

**Status:** Complete

### New Objects

| ID | Type | Name | File |
|----|------|------|------|
| 63009 | Enum | `PremiumCustomerTier` | `src/LimitedEdition/PremiumCustomerTier.Enum.al` |
| 63013 | Table | `PremiumCustomerProfile` | `src/LimitedEdition/PremiumCustomerProfile.Table.al` |
| 63008 | Codeunit | `PremiumAllocationProcessor` | `src/LimitedEdition/PremiumAllocationProcessor.Codeunit.al` |
| 63058 | Page | `PremiumCustomerAllocationHistoryFactBox` | `src/LimitedEdition/PremiumCustomerAllocationHistoryFactBox.Page.al` |
| 63059 | Page | `PremiumCustomerProfileCard` | `src/LimitedEdition/PremiumCustomerProfileCard.Page.al` |
| 63060 | Page | `PremiumCustomerProfileList` | `src/LimitedEdition/PremiumCustomerProfileList.Page.al` |

### Data Model

**`PremiumCustomerTier` enum (63009)**
- Values: `Collector` (0), `Exclusive` (1)

**`PremiumCustomerProfile` table (63013)**
- `ProfileNo.` (Code[20]) — primary key
- `CustomerNo.` (Code[20]) — FK to Customer
- `CustomerName` (Text[100]) — denormalised from Customer.Name on validate
- `Tier` (Enum PremiumCustomerTier) — Collector or Exclusive
- `MemberSince` (Date) — programme enrolment date
- `AllocationPriorityScore` (Integer, 0-100) — within-tier ordering; higher = served first
- `PreferredAleTypes` (Text[250]) — comma-separated item codes for targeted matching
- `TotalAllocationsReceived` (Integer) — running count of fulfilled units
- `LastAllocationDate` (Date) — most recent fulfilment date
- `Notes` (Text[250])
- `Active` (Boolean) — inactive profiles are excluded from priority processing

Table method `EffectivePriorityRank()` returns a single comparable integer:
- Exclusive: 200 + AllocationPriorityScore
- Collector: 100 + AllocationPriorityScore
- Other: AllocationPriorityScore

Key `ActiveTierPriority` (Active, Tier, AllocationPriorityScore) supports the priority-ordered scan.

### Business Logic

**`PremiumAllocationProcessor` codeunit (63008)**

Priority order enforced:
1. Exclusive tier — sorted by `AllocationPriorityScore` descending (highest score first)
2. Collector tier — sorted by `AllocationPriorityScore` descending
3. Standard waitlist — caller invokes `AllocationManager.ProcessNextInQueue` for remaining units

Key procedures:
- `RunPriorityAllocationRun(AllocationNo)` — full pass for a single allocation: processes Exclusive then Collector, then issues a message indicating standard queue processing can continue.
- `ProcessCustomerPriorityAllocations(CustomerNo)` — fulfils all open waitlist entries for a specific premium customer across all Open allocations, used from the card action.
- `IsPremiumCustomer(CustomerNo)` — Boolean check used by other codeunits.
- `GetCustomerPriorityRank(CustomerNo)` — returns effective rank integer for sorting.

The processor delegates actual fulfilment to `AllocationManager.FulfilWaitlistEntry` (codeunit 63006) — no duplication of reservation logic. After each fulfilment, `TotalAllocationsReceived` and `LastAllocationDate` are updated on the profile.

### UI

- **`PremiumCustomerProfileCard`** (63059) — card with General, Priority Settings, Preferences, and Allocation History groups. FactBox shows fulfilled `AllocationWaitlist` entries. Actions: `Process Priority Allocations`, `Activate Profile`, `Deactivate Profile`. Tier field is styled (Exclusive = Strong, Collector = Favorable).
- **`PremiumCustomerProfileList`** (63060) — list with tier, score, member since, totals, and active status. Action: `Run Priority Allocation Pass` (opens allocation picker then calls `RunPriorityAllocationRun`).
- **`PremiumCustomerAllocationHistoryFactBox`** (63058) — list part showing fulfilled `AllocationWaitlist` entries filtered by `CustomerNo.` and `Fulfilled = true`.

---

## Object ID Summary

### New IDs Used

| ID | Type | Name |
|----|------|------|
| 63007 | Codeunit | CapacityAwareDeliveryPlanner |
| 63008 | Codeunit | PremiumAllocationProcessor |
| 63009 | Enum | PremiumCustomerTier |
| 63013 | Table | PremiumCustomerProfile |
| 63058 | Page | PremiumCustomerAllocationHistoryFactBox |
| 63059 | Page | PremiumCustomerProfileCard |
| 63060 | Page | PremiumCustomerProfileList |

### IDs Remaining Available (spot-check)
- Tables: 63014-63799 (excluding 63799 used by IntegrationEvents codeunit)
- Enums: 63010-63799
- Codeunits: 63009-63798
- Pages: 63061-63799
- TableExtensions: 63005-63799

---

## Decisions and Notes

1. **No new tableextension for GAP-035** — `PTEStorageCapacityBarrels` was already present in `Foundation/CustomerExt.TableExt.al`. The worklist suggested `TavernProfileCapacityExt` but adding a duplicate field would conflict. The codeunit approach is the correct implementation path.

2. **Two Customer tableextensions with ID 63000** — a pre-existing issue discovered during Wave 2 analysis. `TavernProfile/Customer.TableExt.al` (CustomerTavernExt) and `Foundation/CustomerExt.TableExt.al` (Customer-TavernProfile) both use ID 63000. This is a conflict inherited from Wave 1 work and should be resolved in a separate cleanup task (not in scope for Wave 2).

3. **`PremiumAllocationProcessor` delegates to `AllocationManager`** — all reservation and fulfilment logic remains in the existing codeunit 63006. The processor only orchestrates ordering.

4. **`RunPriorityAllocationRun` does not auto-chain to standard queue** — callers must explicitly invoke `AllocationManager.ProcessNextInQueue` after the priority pass. This keeps the two behaviours composable and testable independently.
