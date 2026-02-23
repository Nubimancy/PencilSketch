# WeltinaMultiHabitatManagement — Wave 2 Status Report

**GAP:** GAP-042
**Task:** Add IntelligenceSubscription table and report generation codeunit to WeltinaMultiHabitatManagement
**Date Completed:** 2026-02-23
**Status:** Complete

---

## Summary

GAP-042 implements the creature intelligence delivery mechanism for Weltina's Multi-Habitat Management extension. External clients (Customers) can subscribe to territory intelligence data at tiered levels. The system generates structured reports per subscription per period, reads live WardenTerritory risk levels, and — for Premium subscriptions — enriches reports with CreatureBehavioralLog high-stress observations from WeltinaAdvancedCreatureCareProtocols. Unusual activity detection fires a new integration event that downstream subscribers (and GAP-053's tier escalation workflow) can handle.

---

## Objects Created

All objects are in `src/Intelligence/` within the `Nubimancy.MultiHabitat.Intelligence` namespace.

| Object Type | ID    | Name                                  | File |
|-------------|-------|---------------------------------------|------|
| Enum        | 58014 | WeltinaIntelligenceSubscriptionTier   | WeltinaIntelligenceSubscriptionTier.Enum.al |
| Table       | 58024 | IntelligenceSubscription              | IntelligenceSubscription.Table.al |
| Table       | 58025 | WeltinaIntelligenceReport             | WeltinaIntelligenceReport.Table.al |
| Codeunit    | 58007 | IntelligenceReportGenerator           | IntelligenceReportGenerator.Codeunit.al |
| Page        | 58027 | IntelligenceSubscriptionList          | IntelligenceSubscriptionList.Page.al |
| Page        | 58028 | IntelligenceSubscriptionCard          | IntelligenceSubscriptionCard.Page.al |
| Page        | 58029 | IntelligenceReportList                | IntelligenceReportList.Page.al |

**Total: 7 new files. No existing files modified.**

---

## ID Allocation

IDs assigned from the WeltinaMultiHabitatManagement range (58000-58799), all above the highest Wave 1 IDs:

- Highest table ID before this task: 58023 (CreatureTransportRequest) → new tables use 58024, 58025
- Highest enum ID before this task: 58013 (CreatureTransportCareStatus) → new enum uses 58014
- Highest regular codeunit before this task: 58006 (CreatureTransportSubscriber) → new codeunit uses 58007
- Highest page ID before this task: 58026 (WardenTerritoryFactBox) → new pages use 58027, 58028, 58029

No conflicts with Wave 1 reserved IDs (tables 58011-58023, enums 58011-58013, codeunits 58004-58006, pages 58012-58026).

---

## Design Decisions

### Enum: WeltinaIntelligenceSubscriptionTier
Three values: `Basic`, `Standard`, `Premium`. The `Emergency` tier with real-time alerting is explicitly deferred to GAP-053 (SubscriptionRenewalWorkflow) per the worklist specification. The enum is `Extensible = true` so GAP-053 can add the Emergency value via a table extension pattern or by extending the enum directly.

### Table: IntelligenceSubscription
- Territory and species coverage stored as semicolon-separated Code lists in `Text[250]` fields (`CoveredTerritoryCodes`, `CoveredSpeciesCodes`). This avoids introducing a junction table for the subscription scope at this wave while remaining compatible with a future line-table refactor.
- `RenewalDate` key is indexed to support the GAP-053 SubscriptionRenewalWorkflow's expiry scan efficiently.
- `ClientName` is a FlowField from Customer to avoid stale denormalization.

### Table: WeltinaIntelligenceReport
- `ReportContent` (BLOB) stores the full formatted report for archival and future rich-text rendering.
- `ReportContentText` (Text[2048]) stores a plain-text preview for display without BLOB handling overhead.
- `UnusualActivityDetected` and `UnusualActivitySummary` are set by the generator before Insert so they appear on the record immediately and can drive list-page styling.
- `SubscriptionTier` is denormalized onto the report at generation time (snapshot) so tier changes on the subscription do not retroactively alter report classification.

### Codeunit: IntelligenceReportGenerator
- `GenerateReports(PeriodStart, PeriodEnd)` is the single entry point, suitable for a Job Queue.
- Duplicate-prevention guard (`ReportAlreadyExists`) prevents double-generation for the same subscription + period.
- `EnrichWithBehavioralData` references `"Creature Behavioral Log"` from WeltinaAdvancedCreatureCareProtocols by quoted name. This creates a compile-time dependency on that app being installed; the comment in the procedure notes this and explains the graceful-exit pattern (empty CoveredSpeciesCodes exits early; the app must be in the dependency chain to compile).
- `OnUnusualCreatureActivityDetected` integration event follows the same pattern as `MigrationEventPublisher.OnCreatureMigrationUpdated` and `EmergencyAlertNotifier.OnEmergencyAlertDispatched`. It passes both the report and the subscription so subscribers have full context.
- `MarkReportDelivered` is a public procedure callable from the page action or from a future notification subscriber after delivery confirmation.

### Alert Integration
Rather than directly calling `EmergencyAlertNotifier.NotifyEmergencyMission` (which requires a WardenMission record), the generator raises its own `OnUnusualCreatureActivityDetected` integration event. A subscriber codeunit (appropriate for GAP-053) can call the Emergency infrastructure or any other notification channel without coupling the report generator to the emergency mission model. This matches the loose-coupling pattern established by `MigrationEventPublisher`.

### Pages
- `IntelligenceSubscriptionList` (58027): primary list for subscription management, with `GenerateReports` (current-month) and `ViewReports` actions.
- `IntelligenceSubscriptionCard` (58028): full subscription configuration, with the `IntelligenceReportList` embedded as a FactBox part, filtered to the current subscription.
- `IntelligenceReportList` (58029): report browser with `MarkDelivered` and `ViewReportContent` actions. `UnusualActivityDetected = true` rows are styled `Attention` for visual prominence. This page also serves as the FactBox part on the subscription card.

---

## Gaps Addressed

| Requirement | Implementation |
|-------------|----------------|
| IntelligenceSubscription table with tier and territory coverage | Table 58024, enum 58014 |
| IntelligenceReport table with period, content BLOB, delivery status | Table 58025 |
| Report generator reading WardenTerritory risk levels | IntelligenceReportGenerator.BuildTerritoryRiskSummary |
| Report generator reading CreatureBehavioralLog (Premium tier) | IntelligenceReportGenerator.EnrichWithBehavioralData |
| Report content assembly and mark-delivered | IntelligenceReportGenerator.AssembleReportContent, MarkReportDelivered |
| Unusual activity alert event (reusing emergency infrastructure pattern) | OnUnusualCreatureActivityDetected integration event |
| Pages for subscription management and report list | Pages 58027, 58028, 58029 |

---

## Dependencies

- **Blocked by (now resolved):** GAP-040 — EmergencyResponseProtocol and EmergencyAlertNotifier were required before this task. Both are confirmed in `src/Emergency/`.
- **Enables:** GAP-053 (IntelligenceSubscriptionTier enum extension and SubscriptionRenewalWorkflow) — the enum is `Extensible = true` and `RenewalDate` is indexed for efficient expiry scanning.
- **Cross-app:** WeltinaAdvancedCreatureCareProtocols must be a declared app dependency for the `CreatureBehavioralLog` table reference in `EnrichWithBehavioralData` to compile. This dependency already exists conceptually (per the spec's Phase 5 cross-PTE integration notes).

---

## Files Created

```
src/Intelligence/
  WeltinaIntelligenceSubscriptionTier.Enum.al   (enum 58014)
  IntelligenceSubscription.Table.al              (table 58024)
  WeltinaIntelligenceReport.Table.al             (table 58025)
  IntelligenceReportGenerator.Codeunit.al        (codeunit 58007)
  IntelligenceSubscriptionList.Page.al           (page 58027)
  IntelligenceSubscriptionCard.Page.al           (page 58028)
  IntelligenceReportList.Page.al                 (page 58029)
```
