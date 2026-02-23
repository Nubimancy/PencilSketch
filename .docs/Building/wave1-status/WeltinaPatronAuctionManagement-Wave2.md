# WeltinaPatronAuctionManagement — Wave 2 Status Report

**GAP:** GAP-052
**Date:** 2026-02-23
**Extension:** WeltinaPatronAuctionManagement (object range 57,000–57,799)
**Status:** Complete

---

## Summary

GAP-052 adds VIP patron exclusive access control to the WeltinaPatronAuctionManagement extension.
It was blocked by GAP-019 (Wave 1), which established the `NamedEnclosureSponsorship` and
`SponsorshipImpactReport` tables. Wave 2 builds on those foundations.

---

## Objects Created

All new objects are placed in `src/Patronage/` using the existing namespace
`Nubimancy.PatronAuction.Patronage`.

### Enums

| ID    | Name                  | File                              | Description |
|-------|-----------------------|-----------------------------------|-------------|
| 57012 | PatronAccessTier      | PatronAccessTier.Enum.al          | Standard / VIP / Founding — access control tiers for VIP events |
| 57013 | VIPAccessEventStatus  | VIPAccessEventStatus.Enum.al      | Planned / Open / Full / Closed — event lifecycle |

### Tables

| ID    | Name              | File                          | Description |
|-------|-------------------|-------------------------------|-------------|
| 57043 | VIPAccessEvent    | VIPAccessEvent.Table.al       | Exclusive patron experiences (research briefings, private tours, naming ceremonies); MinAccessTier controls eligibility |
| 57044 | VIPEventAttendee  | VIPEventAttendee.Table.al     | One row per patron registration; snapshots AccessTierAtRegistration for audit |

### Codeunit

| ID    | Name                 | File                              | Description |
|-------|----------------------|-----------------------------------|-------------|
| 57042 | PatronAccessChecker  | PatronAccessChecker.Codeunit.al   | Validates patron tier before registration; maps PatronageLevel → PatronAccessTier using ordinal comparison |

### Pages

| ID    | Name                      | File                              | Type     | Description |
|-------|---------------------------|-----------------------------------|----------|-------------|
| 57053 | VIPAccessEventCard        | VIPAccessEventCard.Page.al        | Card     | Create/manage a single VIP event; Register Patron action calls PatronAccessChecker |
| 57054 | VIPEventAttendeeSubpage   | VIPEventAttendeeSubpage.Page.al   | ListPart | Embedded in VIPAccessEventCard showing registered patrons |
| 57055 | VIPAccessEventList        | VIPAccessEventList.Page.al        | List     | Browse/manage all VIP access events; UsageCategory = Lists |
| 57056 | VIPPatronAccessHistory    | VIPPatronAccessHistory.Page.al    | List     | Patron-centric view of all VIP registrations; also used filtered by EventNo from VIPAccessEventList |

---

## Design Decisions

### PatronAccessTier vs PatronageLevel

A new `PatronAccessTier` enum (57012) was created rather than reusing the existing `PatronageLevel` enum (57000). Reasons:
- `PatronageLevel` is a detailed 5-tier fundraising classification (Bronze/Silver/Gold/Platinum/Founding).
- `PatronAccessTier` is a simpler 3-value access control signal used on `VIPAccessEvent.MinAccessTier`.
- Keeping them separate allows the access model to evolve independently of the funding model.

### Tier Mapping in PatronAccessChecker

`PatronAccessChecker.MapLevelToTier()` defines the mapping:

| PatronageLevel | PatronAccessTier |
|----------------|-----------------|
| (blank)        | Standard        |
| Bronze         | Standard        |
| Silver         | Standard        |
| Gold           | VIP             |
| Platinum       | VIP             |
| Founding       | Founding        |

`MeetsTierRequirement()` uses `AsInteger()` ordinal comparison so the hierarchy is enforced
without a long case statement — a higher tier always satisfies a lower requirement.

### VIPAccessEvent.RegistrationCount (FlowField)

`RegistrationCount` is a FlowField calculated from `VIPEventAttendee` count. This allows the
`OnModify` trigger and the card page to check capacity without maintaining a manual counter.
The `OnModify` trigger auto-sets Status to Full when capacity is reached.

### Sponsorship Linkage

`VIPAccessEvent.SponsorshipNo` is an optional foreign key to `NamedEnclosureSponsorship`.
This is specifically for naming ceremony events where the experience is tied to a patron's
enclosure sponsorship. Non-ceremony events (tours, briefings) leave this field blank.

### AccessTierAtRegistration Snapshot

`VIPEventAttendee.AccessTierAtRegistration` records the patron's effective tier at the moment
of registration. This provides an audit trail in case a patron's `PatronageLevel` is changed
after registration but before the event date.

---

## IDs Avoided (Wave 1 in use)

- Tables: 57041 (NamedEnclosureSponsorship), 57042 (SponsorshipImpactReport)
- Codeunit: 57041 (ProvenanceAuthPublisher)
- Pages: 57051 (NamedEnclosureSponsorshipCard), 57052 (SponsorshipImpactReportSubpage)
- All existing tables/pages/codeunits/enums in 57000–57040 range

---

## Files Modified

None. All changes are additive (new files only).

---

## Dependencies

- `NamedEnclosureSponsorship` (table 57041) — Wave 1, GAP-019 — referenced by `VIPAccessEvent.SponsorshipNo`
- `Customer.PTEPatronageLevel` (field 57001 on tableextension 57000 `CustomerPatron`) — read by `PatronAccessChecker`
- `PatronageLevel` enum (57000) — referenced in `PatronAccessChecker.MapLevelToTier()`
