# DelyraMultiplanarWorkCenters - Wave 1 Status

**Extension:** DelyraMultiplanarWorkCenters
**Object Range:** 59,000–59,799
**Date:** 2026-02-23

---

## GAP-010 — Enchanting Apprenticeship Module

**Status:** Complete
**Priority:** P2
**Service:** Apprenticeship & Training

### Files Created

All files written to `PencilSketch/DelyraMultiplanarWorkCenters/src/Apprenticeship/`

| File | Object | ID | Type |
|------|--------|----|------|
| `ApprenticeProgrammeTier.Enum.al` | ApprenticeProgrammeTier | 59007 | enum |
| `ApprenticeStatus.Enum.al` | ApprenticeStatus | 59008 | enum |
| `ApprenticeRegistration.Table.al` | ApprenticeRegistration | 59006 | table |
| `ApprenticeProgressionRecord.Table.al` | ApprenticeProgressionRecord | 59007 | table |
| `PocketDimensionSupervisionLog.Table.al` | PocketDimensionSupervisionLog | 59008 | table |
| `ApprenticeCompletionHandler.Codeunit.al` | ApprenticeCompletionHandler | 59006 | codeunit |
| `ApprenticeProgressionList.Page.al` | ApprenticeProgressionList | 59008 | page (ListPart) |
| `SupervisionLogFactBox.Page.al` | SupervisionLogFactBox | 59009 | page (ListPart) |
| `ApprenticeRegistrationCard.Page.al` | ApprenticeRegistrationCard | 59010 | page (Card) |

### Design Notes

- **ApprenticeRegistration** is the root entity. It holds the guild member, supervisor enchanter (Resource), programme tier (Foundational/Journeyman/Advanced/Master), timeline dates, and status (Active/Suspended/Completed/Withdrawn).
- **ApprenticeProgressionRecord** tracks individual stage completions with assessment scores. Pass threshold is 60/100, recorded via `PassedAssessment` boolean.
- **PocketDimensionSupervisionLog** records individual pocket-dimension work sessions. The `HoursWorked` field validates against the work centre's `MaxStaffHoursPerDay` and issues a warning if exceeded, consistent with the temporal safety model already established in the extension.
- **ApprenticeCompletionHandler** wires to NimbusCore GuildCertification: on `CompleteApprenticeship`, it creates a `GuildMemberCertification` record using the existing NimbusCore tables (GuildMember, GuildCertification, GuildMemberCertification). No new NimbusCore tableextension was required — the existing tables already support this association. The certification's validity period is read from the NimbusCore `GuildCertification.ValidityPeriod(Months)` field, defaulting to 24 months if not set.
- **ApprenticeRegistrationCard** exposes two sub-page parts: progression stages (ApprenticeProgressionList) and supervision sessions (SupervisionLogFactBox). Status-driven workflow actions (Complete Programme, Suspend, Reactivate) are Promoted to the Process category.
- `ApplicationArea = 'Nubimancy-Workshop'` used throughout, consistent with the spec's UI quality requirement.

### Cross-Extension Wiring

The `ApprenticeCompletionHandler.IssueCertification` procedure creates a `GuildMemberCertification` record (table 80013, NimbusCoreFoundation) directly. No new objects were added to NimbusCoreFoundation because the existing Guild module already provides the required structure (GuildMember, GuildCertification, GuildMemberCertification, CertificationStatus enum). The codeunit uses `using Nubimancy.CoreFoundation.Guild` to import the required types.

---

## GAP-030 — Rare Material Sourcing

**Status:** Complete
**Priority:** P3
**Service:** Rare Material Sourcing

### Files Created

All files written to `PencilSketch/DelyraMultiplanarWorkCenters/src/Sourcing/`

| File | Object | ID | Type |
|------|--------|----|------|
| `VendorStatus.Enum.al` | VendorStatus | 59009 | enum |
| `ProcurementRequestStatus.Enum.al` | ProcurementRequestStatus | 59010 | enum |
| `RareMaterialVendor.Table.al` | RareMaterialVendor | 59009 | table |
| `ProcurementRequest.Table.al` | ProcurementRequest | 59010 | table |
| `VendorOnboardingWorkflow.Codeunit.al` | VendorOnboardingWorkflow | 59007 | codeunit |
| `RareMaterialVendorList.Page.al` | RareMaterialVendorList | 59011 | page (List) |
| `RareMaterialVendorCard.Page.al` | RareMaterialVendorCard | 59012 | page (Card) |
| `ProcurementRequestCard.Page.al` | ProcurementRequestCard | 59013 | page (Card) |

### Design Notes

- **RareMaterialVendor** is the vendor catalog. Key fields: Vendor No., Vendor Name, Realm (text + RealmCode linking to BC Country/Region for NimbusCore realm data), Specialisation, EthicalSourcingCertified, ReliabilityRating (0.0–10.0), BCVendorNo (links to BC Vendor once onboarded), Status (Prospect/UnderEvaluation/Approved/Suspended/Rejected).
- **ProcurementRequest** is the formal sourcing request. Key fields: Request No., Material Type, MaterialItemNo (links to BC Item), Quantity Required, UoM, Target Realm + RealmCode, CandidateVendorNo (links to RareMaterialVendor), Status, Requester (auto-set to UserId on insert), Request Date (auto-set to Today on insert), Required By Date. The `CandidateVendorNo.OnValidate` rejects Rejected vendors and auto-advances status from Submitted to VendorIdentified when a vendor is assigned.
- **VendorOnboardingWorkflow** codeunit implements the full vendor lifecycle: `BeginEvaluation`, `ApproveVendor` (requires ethical certification), `RejectVendor`, `SuspendVendor`, `ReinstateVendor`. Also handles `FulfilRequest` and `CancelRequest` for procurement request status transitions. All error messages reference specific entity and status values for clear user feedback.
- **RareMaterialVendorList** is the main catalog browse page with UsageCategory = Lists (appears in Tell Me). Inline workflow actions (Begin Evaluation, Approve, Reject) are enabled/disabled by current status.
- **RareMaterialVendorCard** provides the full vendor profile with all groups and the complete set of workflow actions including Suspend/Reinstate.
- **ProcurementRequestCard** provides request management with Submit, Fulfil, Cancel actions and a Navigate action to jump to the vendor card.

---

## Object ID Summary

IDs used by this wave (within 59,000–59,799 range):

| Range | Object Type | Gap-010 | Gap-030 |
|-------|-------------|---------|---------|
| enums | 59007–59010 | 59007, 59008 | 59009, 59010 |
| tables | 59006–59010 | 59006, 59007, 59008 | 59009, 59010 |
| codeunits | 59006–59007 | 59006 | 59007 |
| pages | 59008–59013 | 59008, 59009, 59010 | 59011, 59012, 59013 |

No collisions with existing objects (pre-wave highest IDs were: tables 59005, pages 59007, codeunits 59005, enums 59006, plus reserved 59799 for IntegrationEvents).
