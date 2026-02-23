# WeltinaMultiHabitatManagement — Wave 3 Status Report

**GAP:** GAP-053
**Task:** Add IntelligenceSubscriptionTier Emergency value, subscription renewal workflow, and emergency alert subscriber to WeltinaMultiHabitatManagement
**Date Completed:** 2026-02-23
**Status:** Complete

---

## Summary

GAP-053 extends the creature intelligence subscription system built in Wave 2 (GAP-042) with three capabilities:

1. **Emergency tier** — An `enumextension` object adds the `Emergency` value to `WeltinaIntelligenceSubscriptionTier` (enum 58014). Emergency-tier subscribers receive immediate intelligence alerts when unusual creature activity is detected, bypassing the normal scheduled report cycle.

2. **Subscription renewal workflow** — `SubscriptionRenewalEngine` (codeunit 58008) scans for subscriptions approaching expiry (default 30-day window), exposes a job-queue-ready entry point (`RunScheduledRenewalScan`), and processes renewals by extending `RenewalDate` by a configurable number of months. All processed renewals are logged to `SubscriptionRenewalLog` (table 58026). Two integration events (`OnRenewalNoticeRequired`, `OnSubscriptionRenewed`) enable downstream notification without coupling the engine to any specific channel.

3. **Emergency alert subscriber** — `EmergencyAlertSubscriber` (codeunit 58009) subscribes to `IntelligenceReportGenerator.OnUnusualCreatureActivityDetected`. For Emergency-tier subscriptions only, it immediately creates a same-day `WeltinaIntelligenceReport` (marked `UnusualActivityDetected = true`) and inserts an `EmergencyAlertLog` (table 58022, GAP-040) entry with an `INTALT-` prefix to distinguish intelligence-originated alerts from warden-mission-driven alerts.

4. **UI** — `SubscriptionRenewalList` (page 58030) shows subscriptions due within 30 days with a Process Renewal action and a Renewal Log drillthrough. `SubscriptionRenewalLogList` (page 58031) provides a read-only audit view of all processed renewals.

---

## Objects Created

All objects are in `src/Intelligence/` within the `Nubimancy.MultiHabitat.Intelligence` namespace.

| Object Type    | ID    | Name                                      | File |
|----------------|-------|-------------------------------------------|------|
| Enum Extension | 58015 | WeltinaIntelligenceSubscriptionTierExt    | WeltinaIntelligenceSubscriptionTierExt.EnumExt.al |
| Table          | 58026 | SubscriptionRenewalLog                    | SubscriptionRenewalLog.Table.al |
| Codeunit       | 58008 | SubscriptionRenewalEngine                 | SubscriptionRenewalEngine.Codeunit.al |
| Codeunit       | 58009 | EmergencyAlertSubscriber                  | EmergencyAlertSubscriber.Codeunit.al |
| Page           | 58030 | SubscriptionRenewalList                   | SubscriptionRenewalList.Page.al |
| Page           | 58031 | SubscriptionRenewalLogList                | SubscriptionRenewalLogList.Page.al |

**Total: 6 new files. No existing files modified.**

---

## ID Allocation

IDs assigned from the WeltinaMultiHabitatManagement range (58000-58799), continuing from Wave 2 allocations:

- Highest enum ext ID before this task: none → new enumextension uses 58015
- Highest table ID before this task: 58025 (WeltinaIntelligenceReport) → new table uses 58026
- Highest regular codeunit before this task: 58007 (IntelligenceReportGenerator) → new codeunits use 58008, 58009
- Highest page ID before this task: 58029 (IntelligenceReportList) → new pages use 58030, 58031

No conflicts. Table 58026 is new (page 58026 "Warden Territory FactBox" occupies page ID 58026, but table and page IDs are separate namespaces in AL).

---

## Design Decisions

### Enum Extension: WeltinaIntelligenceSubscriptionTierExt
Uses `enumextension 58015` extending `WeltinaIntelligenceSubscriptionTier` — the correct approach for adding values to an `Extensible = true` enum in a separate compilation unit. Value ordinal `3` continues the sequence from `Basic=0`, `Standard=1`, `Premium=2`. The extension lives in the same namespace (`Nubimancy.MultiHabitat.Intelligence`) and folder (`src/Intelligence/`) as the base enum to keep all tier-related AL in one location.

### Table: SubscriptionRenewalLog (58026)
A dedicated renewal audit log rather than adding fields to `IntelligenceSubscription`. This keeps renewal history as an append-only record, supports multi-renewal audit trails (a subscription can be renewed many times), and avoids bloating the subscription record with historical date data. Key fields:
- `PreviousRenewalDate` / `NewRenewalDate`: shows exactly what changed.
- `AutomaticRenewal`: distinguishes job-queue-driven renewals from user-triggered ones.
- `ProcessedBy`: captures `UserId()` for manual renewals; set to the job-queue user ID for automatic renewals.
- `SubscriptionTierAtRenewal`: snapshot of tier at time of renewal — tier may change on the subscription later without altering history.
- `SubscriptionNo.` has `TableRelation` to `IntelligenceSubscription` for referential integrity.
- `ClientNo.` is a FlowField from `IntelligenceSubscription` to avoid denormalization.

### Codeunit: SubscriptionRenewalEngine (58008)
- `RunScheduledRenewalScan()` is the job-queue entry point (Object ID = 58008). It raises `OnRenewalNoticeRequired` for each subscription in the 30-day window — it does **not** auto-renew. This is intentional: renewal requires client confirmation in the domain model; the scan only triggers notice dispatch.
- `ProcessRenewal(Subscription, RenewalPeriodMonths, AutomaticRenewal)` handles both manual (page action) and automatic (future auto-renewal scenario) processing with the `AutomaticRenewal` boolean distinguishing the two.
- Date calculation: if `RenewalDate` is still in the future, renewal extends from that future date (preserving any remaining subscription time). If already past, it extends from today to avoid losing time.
- `GetSubscriptionsApproachingRenewal(DaysAhead, var Subscription)` provides a parameterized filter method for callers that need custom windows (e.g., a 7-day urgent window for Emergency-tier subscriptions).
- `GetOverdueRenewalCount()` supports the renewal list page and any dashboard widgets showing overdue counts.
- Two integration events follow the same `[IntegrationEvent(false, false)]` pattern used throughout the extension.

### Codeunit: EmergencyAlertSubscriber (58009)
- Subscribes to `Codeunit::IntelligenceReportGenerator` `OnUnusualCreatureActivityDetected` with `SkipOnMissingLicense = false, SkipOnRecordLock = false` (the last two boolean parameters in `EventSubscriber`).
- Guard clause exits immediately for non-Emergency tiers so Premium subscriptions continue to receive only their scheduled report with the activity flagged — no additional immediate report is created for Premium.
- `CreateImmediateEmergencyReport`: inserts a `WeltinaIntelligenceReport` with `ReportPeriodStart = ReportPeriodEnd = Today()` to clearly mark it as an immediate snapshot, not a periodic report. Report number uses `EMRPT-` prefix (distinct from `RPT-` standard reports) to allow easy filtering.
- `LogEmergencyAlert`: inserts an `EmergencyAlertLog` (table 58022) with `INTALT-` prefix on `AlertNo.`. `MissionNo.` and `ProtocolNo.` are intentionally blank — this alert originates from intelligence data, not a warden mission dispatch. `SLAHours = 1` reflects an Emergency-tier 1-hour acknowledgement expectation. `IncidentType` captures the unusual activity summary for auditability.
- Namespace includes `using Nubimancy.MultiHabitat.Emergency` to resolve `EmergencyAlertLog`.

### Pages
- `SubscriptionRenewalList` (58030): filters on `OnOpenPage` to active subscriptions with `RenewalDate <= Today+30D`. Emergency-tier rows are styled `Strong` so they stand out. Overdue rows are styled `Attention`. Actions: `ProcessRenewal` (12-month default, with confirmation dialog), `RunScan` (manual trigger of the job-queue logic), `ViewRenewalLog` (drillthrough to renewal log filtered to selected subscription), `AllSubscriptions` (navigation to unfiltered list).
- `SubscriptionRenewalLogList` (58031): read-only audit list. `DrillDownPageId` and `LookupPageId` set on the table to this page for consistent navigation.

---

## Integration Points

### Consumes (Wave 2 objects)
| Object | How Used |
|--------|----------|
| `WeltinaIntelligenceSubscriptionTier` (enum 58014) | Extended by enumextension 58015 to add Emergency value |
| `IntelligenceSubscription` (table 58024) | Scanned by SubscriptionRenewalEngine; RenewalDate modified on renewal; SubscriptionTier checked in EmergencyAlertSubscriber |
| `WeltinaIntelligenceReport` (table 58025) | New Emergency-tier immediate reports inserted by EmergencyAlertSubscriber |
| `IntelligenceReportGenerator` (codeunit 58007) | `OnUnusualCreatureActivityDetected` event subscribed to by EmergencyAlertSubscriber |
| `IntelligenceSubscriptionList` (page 58027) | Linked from SubscriptionRenewalList's AllSubscriptions action |
| `IntelligenceSubscriptionCard` (page 58028) | CardPageId for SubscriptionRenewalList (drillthrough) |

### Consumes (Wave 1 objects)
| Object | How Used |
|--------|----------|
| `EmergencyAlertLog` (table 58022, GAP-040) | EmergencyAlertSubscriber inserts INTALT-prefixed alert log entries for Emergency-tier intelligence alerts |

### Exposes (for future subscribers)
| Event | Purpose |
|-------|---------|
| `SubscriptionRenewalEngine.OnRenewalNoticeRequired` | Fire renewal notice communications per approaching-expiry subscription |
| `SubscriptionRenewalEngine.OnSubscriptionRenewed` | Fire renewal confirmation communications after processing |

---

## Gaps Addressed

| Requirement | Implementation |
|-------------|----------------|
| Emergency tier with immediate alerting | enumextension 58015, `Emergency` value 3 |
| Emergency subscribers receive immediate reports on unusual activity | EmergencyAlertSubscriber subscribes to OnUnusualCreatureActivityDetected, inserts same-day WeltinaIntelligenceReport |
| Emergency alert log entries for intelligence-originated alerts | EmergencyAlertSubscriber.LogEmergencyAlert inserts EmergencyAlertLog with INTALT- prefix |
| Renewal workflow scanning subscriptions approaching expiry | SubscriptionRenewalEngine.RunScheduledRenewalScan (job-queue entry point), 30-day default window |
| Renewal processing extending RenewalDate | SubscriptionRenewalEngine.ProcessRenewal, configurable months, smart date calculation |
| Renewal audit log | SubscriptionRenewalLog table 58026 with previous/new dates, tier snapshot, automatic/manual flag |
| UI showing renewals due with Process Renewal action | SubscriptionRenewalList page 58030 |
| Renewal log audit page | SubscriptionRenewalLogList page 58031 |

---

## Dependencies

- **Blocked by (now resolved):** GAP-042 — required enum 58014 (`Extensible = true`), table 58024 (`RenewalDate` field), codeunit 58007 (`OnUnusualCreatureActivityDetected` event), and associated pages.
- **Blocked by (now resolved):** GAP-040 — required `EmergencyAlertLog` table 58022.
- **Cross-app:** `WeltinaAdvancedCreatureCareProtocols` must remain a declared app dependency for `CreatureBehavioralLog` references in `IntelligenceReportGenerator` (Wave 2 dependency, unchanged).

---

## Files Created

```
src/Intelligence/
  WeltinaIntelligenceSubscriptionTierExt.EnumExt.al   (enumextension 58015)
  SubscriptionRenewalLog.Table.al                      (table 58026)
  SubscriptionRenewalEngine.Codeunit.al                (codeunit 58008)
  EmergencyAlertSubscriber.Codeunit.al                 (codeunit 58009)
  SubscriptionRenewalList.Page.al                      (page 58030)
  SubscriptionRenewalLogList.Page.al                   (page 58031)
```
