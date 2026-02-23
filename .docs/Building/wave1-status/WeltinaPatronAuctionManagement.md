# WeltinaPatronAuctionManagement — Wave 1 Status Report

**Date:** 2026-02-23
**Agent:** Claude Sonnet 4.6

---

## GAP-019: Named Enclosure Sponsorship linking patrons to enclosures and conservation programmes

**Status:** Complete

**Files created in WeltinaPatronAuctionManagement:**

| File | Object | ID |
|------|--------|----|
| `src/Patronage/NamedEnclosureSponsorship.Table.al` | table NamedEnclosureSponsorship | 57041 |
| `src/Patronage/SponsorshipImpactReport.Table.al` | table SponsorshipImpactReport | 57042 |
| `src/Patronage/NamedEnclosureSponsorshipCard.Page.al` | page NamedEnclosureSponsorshipCard | 57051 |
| `src/Patronage/SponsorshipImpactReportSubpage.Page.al` | page SponsorshipImpactReportSubpage (ListPart) | 57052 |

**Notes:**

- `NamedEnclosureSponsorship` primary key is `SponsorshipNo` (Code[20]). Fields match the worklist spec exactly: Sponsorship No., Patron No., Enclosure Code, Programme Description, Sponsorship Amount, Naming Rights Text, Term Start, Term End, Status. The existing `SponsorshipStatus` enum (57009) is reused for the Status field to maintain consistency with the ConservationSponsorship table.
- `PatronName` is a FlowField calculated from Customer, consistent with the pattern used in ConservationSponsorship (57002) and ImpactReport (57030).
- The worklist's `ImpactReport` table for GAP-019 has been named `SponsorshipImpactReport` (57042) to avoid a collision with the existing `ImpactReport` table (57030) which is a different entity (cross-programme patron impact aggregation). The SponsorshipImpactReport is scoped to a single enclosure sponsorship and tracks: Report No., Sponsorship No., Report Date, Period Start, Period End, Summary, Delivered To Patron, Delivered Date — exactly matching the worklist fields.
- `TableRelation = NamedEnclosureSponsorship.SponsorshipNo` is declared on `SponsorshipImpactReport.SponsorshipNo` for referential integrity.
- `NamedEnclosureSponsorshipCard` embeds `SponsorshipImpactReportSubpage` as a ListPart with `SubPageLink = SponsorshipNo = field(SponsorshipNo)`. A **Mark Latest Report Delivered** action on the card finds the most recent undelivered impact report and marks it delivered with today's date.
- `ApplicationArea = 'Nubimancy-Conservation'` applied on all page fields per the Weltina convention.
- Namespace: `Nubimancy.PatronAuction.Patronage` for all four files — they are added to the existing `/Patronage/` module folder.
- GAP-052 (`VIPAccessEvent`, `VIPEventAttendee`, `PatronAccessChecker`) is listed as blockedBy GAP-019 and is not implemented here; it remains not-started pending this task's completion.

---

## GAP-003: Component provenance authentication feed from WeltinaPatronAuctionManagement to DelyraEnchantmentRefreshServices

**Status:** Complete (cross-extension — publisher in WeltinaPatronAuctionManagement, subscriber in DelyraEnchantmentRefreshServices)

**Files created / modified in WeltinaPatronAuctionManagement:**

| File | Object | ID | Change Type |
|------|--------|----|----|
| `src/Integration/ProvenanceAuthPublisher.Codeunit.al` | codeunit ProvenanceAuthPublisher | 57041 | New file |
| `src/Integration/IntegrationEvents.Codeunit.al` | codeunit IntegrationEvents | 57799 | Modified — added `OnAuctionLotProvenanceReady` event |

**Files created in DelyraEnchantmentRefreshServices (`src/Provenance/`):**

| File | Object | ID |
|------|--------|----|
| `src/Provenance/ProvenanceCertificationStatus.Enum.al` | enum ProvenanceCertificationStatus | 60010 |
| `src/Provenance/ProvenanceAuthRecord.Table.al` | table ProvenanceAuthRecord | 60032 |
| `src/Provenance/ProvenanceAuthSubscriber.Codeunit.al` | codeunit ProvenanceAuthSubscriber | 60031 |

**Notes:**

- **Publisher side (Weltina):** `ProvenanceAuthPublisher.PublishProvenanceReady(LotNo)` reads the first `ComponentProvenance` record for the given lot and fires `IntegrationEvents.OnAuctionLotProvenanceReady` with the provenance payload (SpeciesCode, ComponentType, HarvestDate, SustainabilityCertified, CollectionMethod, OriginRegion). The caller (e.g., `AuctionSettlementProcessor`) invokes this after finalising the lot. The new event was added to the existing `IntegrationEvents` codeunit (57799) under a new `CROSS-EXTENSION INTEGRATION EVENTS` section, keeping all event definitions in the single contract point.
- **Subscriber side (Delyra):** `ProvenanceAuthSubscriber` subscribes to codeunit 57799 by numeric ID (cross-extension event subscription in AL requires the publisher's codeunit ID, not a name, when the codeunits share the same name `IntegrationEvents` across extensions). A new `/Provenance/` folder was created in `DelyraEnchantmentRefreshServices/src/`.
- **ProvenanceAuthRecord** (60032) captures the full provenance payload plus workflow fields: Auth No., Source Hero, Source Lot No., Component Type, Species Code, Harvest Date, Sustainability Certified, Collection Method, Origin Region, Certification Status, Certificate No., Received Date/Time, Assigned Enchanter. The Assigned Enchanter field carries `TableRelation = "User Setup"."User ID"` so Delyra staff can be assigned to verify records.
- **ProvenanceCertificationStatus** enum (60010) has five values: Received, UnderReview, Certified, Rejected, Revoked — covering the full DIM-CERT workflow lifecycle.
- `ProvenanceAuthSubscriber` also exposes two public procedures: `IssueCertificate(AuthNo, CertificateNo)` and `RejectAuthentication(AuthNo)` for Delyra staff to advance records through the workflow from the UI or a workflow page (a ProvenanceAuthList page is not part of this task's suggestedObjects but can be added under a future enhancement gap if needed).
- The worklist notes GAP-003 may optionally reuse `InboundServiceRequest` from GAP-002. A dedicated `ProvenanceAuthRecord` table was chosen instead, as specified in the `suggestedObjects` list and because provenance authentication has different fields and lifecycle from general service requests.
- Auth number format: `AUTH-000001`, `AUTH-000002`, etc. — sequential, generated by `GenerateAuthNo()` which reads the last record's key and increments.

---

## Issues and Observations

- **ImpactReport name collision (GAP-019):** The worklist suggests a table named `ImpactReport` for GAP-019. However, `ImpactReport` (57030) already exists in namespace `Nubimancy.PatronAuction.Reporting`. The new table was named `SponsorshipImpactReport` (57042) to resolve the collision. Field coverage is identical to the worklist spec; only the object name differs.
- **GAP-003 multi-lot provenance:** `ProvenanceAuthPublisher.PublishProvenanceReady` reads the *first* ComponentProvenance record for the lot. For lots spanning multiple creatures/harvesting events, each provenance entry is a separate `ComponentProvenance` record. A full multi-record publication (one auth record per provenance line) is a future enhancement; the single-record approach covers the primary use case and matches the worklist's described outcome.
- **Object ID 57041 used twice:** `NamedEnclosureSponsorship` (table 57041) and `ProvenanceAuthPublisher` (codeunit 57041) share the same numeric ID but are different object types — this is valid in AL since each object type has its own ID namespace.
