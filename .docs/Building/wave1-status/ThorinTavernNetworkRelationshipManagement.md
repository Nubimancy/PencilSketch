# ThorinTavernNetworkRelationshipManagement - Wave 1 Status Report

**Extension:** ThorinTavernNetworkRelationshipManagement
**Object Range:** 63,000-63,799
**Date:** 2026-02-23
**Tasks Implemented:** GAP-016, GAP-036, GAP-050

---

## GAP-016 — Add TavernDeliverySchedule and ForwardDeliveryOrder to ThorinTavernNetworkRelationshipManagement

**Status:** Complete

**Gap Addressed:** No proactive recurring delivery schedule — delivery was tracked after the fact via courier performance, not managed as a forward schedule per tavern.

**Files Created** (under `src/DeliverySchedule/`):

| File | Object | ID | Notes |
|------|--------|----|-------|
| `DeliveryFrequency.Enum.al` | enum DeliveryFrequency | 63006 | Values: Weekly, Biweekly, Monthly, Quarterly, OnDemand |
| `ForwardDeliveryOrderStatus.Enum.al` | enum ForwardDeliveryOrderStatus | 63007 | Values: Open, Assigned, InTransit, Delivered, Cancelled |
| `TavernDeliverySchedule.Table.al` | table TavernDeliverySchedule | 63006 | Fields: Schedule No., Tavern No., TavernName (FlowField), Frequency, Preferred Route Code, Next Scheduled Date, Horizon Days, Ale Types Covered, Estimated Barrels Per Delivery, Active, Notes |
| `ForwardDeliveryOrder.Table.al` | table ForwardDeliveryOrder | 63007 | Fields: Order No., Schedule No., Tavern No., Planned Date, Status, Courier No., Generated On, Estimated Barrels, Route Code, Actual Delivery Date, Delivery Notes |
| `DeliveryOrderGenerator.Codeunit.al` | codeunit DeliveryOrderGenerator | 63005 | Public: GenerateForwardOrders() (job queue entry point), GenerateOrdersForSchedule(). Rolls horizon forward, deduplicates, handles OnDemand guard |
| `ForwardDeliveryOrderSubpage.Page.al` | page ForwardDeliveryOrderSubpage | 63052 | ListPart with Cancel action |
| `TavernDeliveryScheduleCard.Page.al` | page TavernDeliveryScheduleCard | 63050 | Card with ForwardDeliveryOrders subpart; actions: Generate Forward Orders, Tavern Profile navigation |

**Notes:**
- Order number generation uses a simple sequential prefix scheme (`FDO-N`). A production deployment should wire this to a BC No. Series record.
- The `OnDemand` frequency exits early to prevent infinite loop. All other frequencies use AL `CalcDate` with standard date formula strings.
- `TavernDeliverySchedule.TavernName` is a FlowField lookup onto `Customer.Name`.

---

## GAP-036 — Add LimitedEditionAllocation and AllocationWaitlist to ThorinTavernNetworkRelationshipManagement

**Status:** Complete

**Gap Addressed:** No allocation management entity for limited editions — AleTypeProfile had a Limited Edition category but no allocation or waitlist workflow; no collector or premium customer allocation tracking for rare brews.

**Files Created** (under `src/LimitedEdition/`):

| File | Object | ID | Notes |
|------|--------|----|-------|
| `AllocationStatus.Enum.al` | enum AllocationStatus | 63008 | Values: Planned, Open, FullyAllocated, Released, Closed |
| `LimitedEditionAllocation.Table.al` | table LimitedEditionAllocation | 63008 | Fields: Allocation No., Ale Type Code, AleDescription (FlowField), Total Units, Allocated Units, Remaining Units, Release Date, Allocation Deadline, Status, Brewery Vendor No., Description. Triggers on TotalUnits/AllocatedUnits recalculate RemainingUnits |
| `AllocationWaitlist.Table.al` | table AllocationWaitlist | 63009 | Fields: Waitlist No., Allocation No., Customer No., Requested Quantity, Request Date, Position, Fulfilled, Fulfilled Quantity, Fulfilled Date, Notes, Notification Sent |
| `AllocationManager.Codeunit.al` | codeunit AllocationManager | 63006 | Public: AddToWaitlist, FulfilWaitlistEntry, ProcessNextInQueue, ResequenceWaitlist, RemoveFromWaitlist, OpenAllocation, CloseAllocation. Enforces duplicate prevention and partial fulfilment |
| `AllocationWaitlistSubpage.Page.al` | page AllocationWaitlistSubpage | 63053 | ListPart with Fulfil Entry and Remove from Waitlist actions |
| `LimitedEditionAllocationCard.Page.al` | page LimitedEditionAllocationCard | 63051 | Card with Waitlist subpart; actions: Open for Requests, Close Allocation, Fulfil Next in Queue; conditional enable via CanOpen/CanClose Boolean vars |

**Notes:**
- `RemainingUnits` is a stored (non-FlowField) integer recalculated on `TotalUnits.OnValidate` and `AllocatedUnits.OnValidate`. AL FlowFields do not support arithmetic between two non-aggregated fields from the same record; this is the correct pattern.
- Waitlist numbering uses simple `AWL-N` sequential scheme — same production recommendation as above applies.
- `AllocationManager.FulfilWaitlistEntry` supports partial fulfilment (allocated fewer units than requested) and updates `NotificationSent` as part of fulfilment.

---

## GAP-050 — Add TavernTapConfiguration and ServingBestPractice tables to ThorinTavernNetworkRelationshipManagement

**Status:** Complete

**Gap Addressed:** No tap management or serving best practices tracking in the extension.

**Files Created** (under `src/TavernTapManagement/`):

| File | Object | ID | Notes |
|------|--------|----|-------|
| `TavernTapConfiguration.Table.al` | table TavernTapConfiguration | 63010 | Fields: Configuration No., Tavern No., TavernName (FlowField), Number of Taps, Configured Date, Configured By, Notes |
| `TavernTapLine.Table.al` | table TavernTapLine | 63011 | Fields: Configuration No. + Tap No. (compound PK), Ale Type Code, Serving Temperature, Last Cleaned Date, Cleaning Interval Days, Next Cleaning Due Date, Notes. `IsCleaningDue()` method returns Boolean. Triggers on LastCleanedDate/CleaningIntervalDays recalculate NextCleaningDueDate |
| `ServingBestPractice.Table.al` | table ServingBestPractice | 63012 | PK = Ale Type Code. Fields: Recommended Serving Temp, Temp Tolerance, Pour Technique, Glassware Type, Tasting Notes, Last Reviewed Date, Reviewed By, Food Pairing Notes, Storage Guidelines |
| `TavernTapLineSubpage.Page.al` | page TavernTapLineSubpage | 63055 | ListPart with Mark as Cleaned action; CleaningStyle highlight via `IsCleaningDue()` |
| `TavernTapConfigurationCard.Page.al` | page TavernTapConfigurationCard | 63054 | Card with TapLines subpart; actions: Tavern Profile nav, Serving Best Practices nav, Mark All Taps Cleaned |
| `ServingBestPracticeList.Page.al` | page ServingBestPracticeList | 63056 | List page with UsageCategory = Lists; CardPageId = ServingBestPracticeCard |
| `ServingBestPracticeCard.Page.al` | page ServingBestPracticeCard | 63057 | Card with Mark as Reviewed action |

**Notes:**
- `CleaningDue` was initially modelled as a FlowField boolean expression, which is not valid AL. It was replaced with `NextCleaningDueDate` (a stored Date field recalculated by triggers) and an `IsCleaningDue()` procedure that the subpage calls in `OnAfterGetRecord` to drive the `StyleExpr`.
- `ServingBestPractice` is keyed by `AleTypeCode` (one record per ale type), mirroring the pattern used by `AleTypeProfile` in the Dwarven Ale Quality Tracking PTE.

---

## Object ID Summary

| Object Type | ID Range Used |
|-------------|--------------|
| Tables | 63006, 63007, 63008, 63009, 63010, 63011, 63012 |
| Enums | 63006, 63007, 63008 |
| Codeunits | 63005, 63006 |
| Pages | 63050, 63051, 63052, 63053, 63054, 63055, 63056, 63057 |

All IDs are within the allocated range of 63,000-63,799. The existing highest table ID was 63005 and highest page ID was 63043, so no collisions occur.

---

## Known Limitations / Follow-up Items

1. **No. Series integration** — `DeliveryOrderGenerator` and `AllocationManager` use simple sequential numbering (`FDO-N`, `AWL-N`). These should be replaced with proper BC No. Series records when the extension is production-hardened.
2. **GAP-035 dependency** — GAP-035 (Capacity-Aware Delivery Planner) blocks on GAP-016. The `TavernDeliverySchedule` and `ForwardDeliveryOrder` tables provide the foundation needed for GAP-035's `CapacityAwareDeliveryPlanner` codeunit to extend `DeliveryOrderGenerator`.
3. **GAP-051 dependency** — GAP-051 (PremiumCustomerProfile) blocks on GAP-036. The `LimitedEditionAllocation` and `AllocationWaitlist` tables provide the allocation side; GAP-051 will add the collector-tier priority scoring that feeds into waitlist positioning.
4. **Tap configuration history** — Currently each `TavernTapConfiguration` is a point-in-time record. Consider whether a tavern should maintain a configuration history (multiple records per tavern over time) or whether the single-record-per-tavern pattern (with versioned history via a separate history table) would be more appropriate for reporting.
