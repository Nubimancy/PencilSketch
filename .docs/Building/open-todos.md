# Open TODOs — Post Gap-Fill Build

**As of:** 2026-02-23
**Commit:** 5378b3e — 319 files, 32,767 insertions

---

## 1. Compilation Risks (fix before first build attempt)

- **ID collision** — `HeroDiplomaticStatus` table 80054 and page 80054 share the same object ID in `NimbusCoreFoundation`. The page needs to be renumbered to an unused ID in the 80000-80799 range.

- **GAP-026 table name references** — `ReportGenerationEngine` (in `RiniMultiRealmSportsBroadcasting` or similar) references these four tables by name: `CityMarketAnalysis`, `RouteProfitability`, `CompetitiveIntelligence`, `TradeOpportunity`. Verify the exact AL object names match what was actually generated in the relevant extension.

- **Cross-extension event IDs** — Two subscribers hardcode publisher codeunit IDs that need verifying:
  - GAP-003: subscriber binds to `codeunit 57799` — verify that is the actual ID of the `ProvenanceAuthPublisher` in `WeltinaPatronAuctionManagement`
  - GAP-002: subscriber binds to `codeunit 62799` — verify that is the actual ID of the `ReEnchantmentOrderPublisher` in `ThorinDwarvenAleQualityTracking`

---

## 2. Call Sites with No Callers Yet

These codeunits were built correctly but nothing calls them yet — the features are invisible until wired.

- **`MigrationEventPublisher.PublishMigrationUpdated()`** (`WeltinaMultiHabitatManagement`) — No migration corridor editor exists to fire this event. Need to either create a corridor management page or add a trigger to whatever table/page manages migration corridor records.

- **`CreatureTransportPublisher.NotifyLivingCargoBooked()`** (`BranMysticalRoutePlanning`) — Needs to be called from NimbusSupply's shipment booking workflow when a shipment line with living-cargo classification is confirmed. Likely a pageextension on the NimbusSupply shipment posting flow or a subscriber on an existing NimbusSupply integration event.

- **`OnEmergencyAlertDispatched`** (`WeltinaMultiHabitatManagement`, `EmergencyAlertNotifier`) — Integration event fires but has no concrete subscriber. A notification codeunit needs to subscribe and deliver alerts via whatever channel is appropriate (scroll message, portal ping, etc.).

---

## 3. UI Surfacing Not Wired

These pages/parts were built and noted for surfacing but never got the final pageextension.

- **`CreatureMigrationAlertList`** (`BranMysticalRoutePlanning`) — Built as a FactBox list page. Needs a pageextension on NimbusSupply's `RouteCard` (page 81011 or similar) adding it as a FactBox part with `SubPageLink = RouteCode = field(Code)` filtered to unresolved alerts.

- **`WeatherObservationFactBox`** (`BranMysticalRoutePlanning`) — Same situation. Needs a pageextension on NimbusSupply's `RouteCard` adding it as a FactBox part with `SubPageLink = RouteSegmentRouteCode = field(Code), Resolved = const(false)`.

---

## 4. Infrastructure / Configuration

- **`SubscriptionRenewalEngine` job queue entry** (`WeltinaMultiHabitatManagement`) — Codeunit 58008 is job-queue-ready (`RunScheduledRenewalScan` is the entry point, Object ID = 58008). The actual Job Queue Entry record needs to be created in setup — recommend a one-time install codeunit or a setup page action that creates it if missing.

---

## 5. Quality Review (recommended before ship)

The 9-category review pass (naming, dataModel, businessLogic, performance, security, errorHandling, extensibility, ux, Sustainability) has not been run over the ~220 new AL files. Use the review agent pattern in `.docs/Reviewing/review-agentic-work.instructions.md` to run the full pass before compilation or AppSource submission.
