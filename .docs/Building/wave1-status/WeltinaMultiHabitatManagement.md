# WeltinaMultiHabitatManagement — Wave 1 Build Status

**Date:** 2026-02-23
**Agent:** Claude Sonnet 4.6
**Extensions touched:** WeltinaMultiHabitatManagement (58000-58799), BranMysticalRoutePlanning (50000-50799)

---

## GAP-001 — Creature Migration Event Publisher + Subscriber

**Status:** Complete

**Files created:**

### WeltinaMultiHabitatManagement
- `src/Integration/MigrationEventPublisher.Codeunit.al` — codeunit 58004
  Exposes `PublishMigrationUpdated()` procedure and `OnCreatureMigrationUpdated` integration event. Call `PublishMigrationUpdated()` from wherever WardenTerritory migration data is updated (e.g., from a WardenMission debrief action or a dedicated corridor record editor once one is built).

### BranMysticalRoutePlanning
- `src/Migration/CreatureMigrationAlert.Table.al` — table 50005
  Stores inbound migration corridor alerts. Links to Location (CorridorFrom/CorridorTo) and RouteSegmentDetail.RouteCode for route-segment cross-referencing.
- `src/Migration/MigrationAlertSubscriber.Codeunit.al` — codeunit 50004
  Subscribes to `OnCreatureMigrationUpdated` and inserts CreatureMigrationAlert records. Generates sequential alert numbers prefixed `MIG-`.
- `src/Migration/CreatureMigrationAlertList.Page.al` — page 50012
  List page with Acknowledge action and severity styling. Intended to be surfaced as a FactBox on Route Card.

**Notes:**
- The publisher's `PublishMigrationUpdated()` entry point needs to be called from the appropriate business logic once a migration corridor editor or WardenMission debrief workflow is in place.
- The TableRelation on `Route Code` references `"Route Segment Detail".RouteCode` which requires a using directive if Route namespace is not visible — add `using Nubimancy.MysticalRoute.Route;` in the table file if compiler requires it.

---

## GAP-018 — Wild Population Census

**Status:** Complete

**Files created (all in WeltinaMultiHabitatManagement):**

- `src/Conservation/WildPopulationCensus.Table.al` — table 58011
  Census header with WardenTerritory FK, population estimate, confidence rating, margin of error, and FlowField count of observation lines.
- `src/Conservation/CensusObservationLine.Table.al` — table 58012
  Line-level sighting records with observation time, count, location description, supporting evidence, age group, and sex.
- `src/Conservation/WildPopulationCensusCard.Page.al` — page 58011
  Document card with observation lines subpage and WardenTerritory FactBox.
- `src/Conservation/CensusObservationSubpage.Page.al` — page 58012
  ListPart for embedding in the census card.
- `src/Warden/WardenTerritoryFactBox.Page.al` — page 58024
  CardPart providing read-only WardenTerritory summary. Shared by WildPopulationCensusCard and EcologicalSurveyCard.

**Notes:**
- No WardenTerritory FactBox existed prior to this wave; page 58024 was created to satisfy both GAP-018 and GAP-039.

---

## GAP-020 — Species Yield Profile and Creature Yield Events

**Status:** Complete

**Files created (all in WeltinaMultiHabitatManagement):**

- `src/Conservation/SpeciesYieldProfile.Table.al` — table 58013
  Maps species + component type to yield cadence, seasonal modifiers, max annual yield, ethical harvesting notes, vet approval requirement, and minimum creature age.
- `src/Conservation/CreatureYieldEvent.Table.al` — table 58014
  Records actual harvest events per individual creature, with FK to SpeciesYieldProfile via (SpeciesCode, ComponentType) and optional link to BC Item for inventory integration.
- `src/Conservation/SpeciesYieldProfileList.Page.al` — page 58013
  List for managing species yield profiles, with navigation to yield events.
- `src/Conservation/CreatureYieldEventList.Page.al` — page 58014
  List for reviewing yield history by creature or species, with navigation to the corresponding profile.

**Notes:**
- `CreatureYieldEvent.LinkedItemNo.` uses `TableRelation = Item."No."` to enable downstream inventory linkage. No Item integration logic is implemented yet — the field acts as a reference field for manual or future automated linkage.

---

## GAP-037 — Habitat Restoration Consultation

**Status:** Complete

**Files created (all in WeltinaMultiHabitatManagement):**

- `src/Consultation/RestorationAssessmentStatus.Enum.al` — enum 58011
  Values: Requested, InProgress, DraftComplete, ClientReview, Delivered.
- `src/Consultation/HabitatRestorationConsultation.Table.al` — table 58015
  Header with Customer FK, ecosystem type, request date, lead warden, status, delivered date, and site address. FlowField count of recommendation lines.
- `src/Consultation/RestorationRecommendationLine.Table.al` — table 58016
  Line-level recommendations with category, description, priority (1-5), estimated cost, currency, and implementation timeframe.
- `src/Consultation/HabitatRestorationConsultationCard.Page.al` — page 58015
  Document card with status workflow actions (StartAssessment, CompleteDraft, SendForClientReview, MarkDelivered) and recommendation lines subpage.
- `src/Consultation/RestorationRecommendationsSubpage.Page.al` — page 58016
  ListPart with priority styling for embedding in the consultation card.

**Notes:**
- Status transitions are enforced via `Enabled` expressions on actions — only the valid next step is enabled at each status.
- Billing integration (posting a service invoice from a delivered consultation) is not yet implemented and would be a natural P4 follow-on.

---

## GAP-038 — Conservation Campaign Management

**Status:** Complete

**Files created (all in WeltinaMultiHabitatManagement):**

- `src/Campaign/ConservationCampaign.Table.al` — table 58017
  Campaign header with conservation topic, target audience, channel, linked species, linked habitat (FK to HabitatProfile), date range, status (Code[20] for flexibility), budget, and FlowField activity count.
- `src/Campaign/CampaignActivity.Table.al` — table 58018
  Activity lines with date, description, outcome, audience reached, lead name, and cost. OnInsert/OnModify/OnDelete triggers maintain the parent campaign's ReachCount as a running total.
- `src/Campaign/ConservationCampaignCard.Page.al` — page 58017
  Document card with reach metrics group, Activate and Complete status actions, and activity subpage.
- `src/Campaign/CampaignActivitySubpage.Page.al` — page 58018
  ListPart for embedding in the campaign card.

**Notes:**
- `Status` is implemented as `Code[20]` rather than an enum to allow teams to define their own campaign lifecycle values without requiring a code change. Common values: Planned, Active, Completed, Cancelled.
- ReachCount is maintained by triggers on CampaignActivity, not as a FlowField, to allow manual override if needed.

---

## GAP-039 — Ecological Survey and Structured Findings

**Status:** Complete

**Files created (all in WeltinaMultiHabitatManagement):**

- `src/Survey/SurveyStatus.Enum.al` — enum 58012
  Values: Planned, InField, DataCapture, DraftReport, Finalised.
- `src/Survey/EcologicalSurvey.Table.al` — table 58019
  Survey header with WardenTerritory FK, survey date, surveyor warden, methodology, status, findings summary, FlowField finding count, optional client FK, and completed date.
- `src/Survey/SurveyFinding.Table.al` — table 58020
  Finding lines with category, severity (1-5), description, recommended action, follow-up flag, and follow-up due date.
- `src/Survey/EcologicalSurveyCard.Page.al` — page 58020
  Document card with status workflow actions (GoInField, StartDataCapture, DraftReport, FinaliseReport), findings subpage, and WardenTerritory FactBox.
- `src/Survey/SurveyFindingSubpage.Page.al` — page 58019
  ListPart with severity styling for embedding in the survey card.

**Notes:**
- WardenTerritoryFactBox (page 58024) is shared with GAP-018 (WildPopulationCensusCard).

---

## GAP-040 — Emergency Response Protocol and Alert Notification

**Status:** Complete

**Files created (all in WeltinaMultiHabitatManagement):**

- `src/Emergency/EmergencyResponseProtocol.Table.al` — table 58021
  Protocol configuration with incident type, SLA hours, three-level escalation chain, notification method, and active flag.
- `src/Emergency/EmergencyAlertLog.Table.al` — table 58022
  Audit log for dispatched alerts, linking to WardenMission and EmergencyResponseProtocol with acknowledgement tracking.
- `src/Emergency/EmergencyAlertNotifier.Codeunit.al` — codeunit 58005
  Main entry point is `NotifyEmergencyMission(WardenMission)`. Filters on `MissionType = EmergencyResponse`, finds an active matching protocol by incident type keyword match, logs an EmergencyAlertLog record, and fires `OnEmergencyAlertDispatched` integration event for downstream notification delivery.
- `src/Emergency/EmergencyResponseProtocolList.Page.al` — page 58021
  Configuration list page with Activate/Deactivate actions and navigation to alert log.
- `src/Emergency/EmergencyResponseProtocolCard.Page.al` — page 58022
  Card page for detailed protocol configuration.
- `src/Emergency/EmergencyAlertLogList.Page.al` — page 58023
  Read-only audit list with Acknowledge action.

**Notes:**
- `NotifyEmergencyMission()` must be called from the WardenMission table's `OnInsert` trigger (or an event subscriber on the mission insert event). This wiring is not yet done — add a call in WardenMission.Table.al's `OnInsert` trigger guarded by `if MissionType = MissionType::EmergencyResponse then EmergencyAlertNotifier.NotifyEmergencyMission(Rec);`
- Protocol matching uses a case-insensitive substring filter on IncidentType. This is intentionally flexible — refine to exact match if stricter protocol governance is required.
- Actual notification delivery (scroll, rune, portal) is delegated to subscribers of `OnEmergencyAlertDispatched` — no concrete notification channel is hard-wired into the codeunit.

---

## Object ID Summary

### WeltinaMultiHabitatManagement new objects (58011+)

| ID | Type | Name |
|----|------|------|
| 58004 | Codeunit | MigrationEventPublisher |
| 58005 | Codeunit | EmergencyAlertNotifier |
| 58011 | Enum | RestorationAssessmentStatus |
| 58011 | Table | WildPopulationCensus |
| 58025 | Page | WildPopulationCensusCard |
| 58012 | Enum | SurveyStatus |
| 58012 | Table | CensusObservationLine |
| 58012 | Page | Census Observation Subpage |
| 58013 | Table | SpeciesYieldProfile |
| 58013 | Page | Species Yield Profile List |
| 58014 | Table | CreatureYieldEvent |
| 58014 | Page | Creature Yield Event List |
| 58015 | Table | HabitatRestorationConsultation |
| 58015 | Page | Habitat Restoration Consultation Card |
| 58016 | Table | RestorationRecommendationLine |
| 58016 | Page | Restoration Recommendations Subpage |
| 58017 | Table | ConservationCampaign |
| 58017 | Page | Conservation Campaign Card |
| 58018 | Table | CampaignActivity |
| 58018 | Page | Campaign Activity Subpage |
| 58019 | Table | EcologicalSurvey |
| 58019 | Page | Survey Finding Subpage |
| 58020 | Table | SurveyFinding |
| 58020 | Page | Ecological Survey Card |
| 58021 | Table | EmergencyResponseProtocol |
| 58021 | Page | Emergency Response Protocol List |
| 58022 | Table | EmergencyAlertLog |
| 58022 | Page | Emergency Response Protocol Card |
| 58023 | Page | Emergency Alert Log List |
| 58026 | Page | Warden Territory FactBox |

### BranMysticalRoutePlanning new objects

| ID | Type | Name |
|----|------|------|
| 50004 | Codeunit | MigrationAlertSubscriber |
| 50005 | Table | CreatureMigrationAlert |
| 50012 | Page | CreatureMigrationAlertList |

---

## Follow-On Actions Required

1. **WardenMission.Table.al** — Add `OnInsert` trigger call to `EmergencyAlertNotifier.NotifyEmergencyMission(Rec)` guarded by `MissionType = EmergencyResponse` check.
2. **MigrationEventPublisher.PublishMigrationUpdated()** — Wire the call into wherever migration corridor data is updated (no dedicated corridor editor exists yet in this extension; consider calling from WardenMission debrief or adding a CreatureMigrationCorridor table in a future wave).
3. **CreatureMigrationAlertList** — Surface as a FactBox on the Bran Route Card page (add part reference to RoutePlanningWorkspace or a Route Card once one exists).
4. **EmergencyAlertNotifier.OnEmergencyAlertDispatched** — Implement a concrete notification subscriber (e.g., magical scroll email analog) in an appropriate integration codeunit.
