# DelyraEnchantmentRefreshServices — Wave 1 Status Report

**Date:** 2026-02-23
**Agent:** Delyra agent
**Tasks:** GAP-009, GAP-011, GAP-046

---

## GAP-009 — External Authentication & Certification Services

**Status:** Complete

**Description:** Added an external item authentication service so Delyra can offer DIM-CERT certification as a standalone billable service for customer-submitted items she did not produce herself.

### Files Created

| File | Object | ID |
|------|--------|----|
| `src/Authentication/AuthRequestStatus.Enum.al` | `enum 60011 AuthRequestStatus` | 60011 |
| `src/Authentication/ExternalAuthRequest.Table.al` | `table 60013 ExternalAuthRequest` | 60013 |
| `src/Authentication/AuthenticationCertificate.Table.al` | `table 60014 AuthenticationCertificate` | 60014 |
| `src/Authentication/AuthRequestWorkflow.Codeunit.al` | `codeunit 60022 AuthRequestWorkflow` | 60022 |
| `src/Authentication/ExternalAuthRequestCard.Page.al` | `page 60051 ExternalAuthRequestCard` | 60051 |
| `src/Authentication/ExternalAuthRequestList.Page.al` | `page 60052 ExternalAuthRequestList` | 60052 |
| `src/Authentication/AuthCertificateFactBox.Page.al` | `page 60053 AuthCertificateFactBox` | 60053 |
| `src/Authentication/AuthCertificateList.Page.al` | `page 60054 AuthCertificateList` | 60054 |

### Implementation Notes

- `AuthRequestStatus` enum covers the full workflow: Submitted → InReview → AwaitingPhysicalInspection → Certified | Rejected. Revoked is a terminal state triggered by certificate revocation.
- `ExternalAuthRequest` stores item description, submitting customer, submission date, authentication scope, assigned enchanter, and physical inspection details.
- `AuthenticationCertificate` links to a completed request and records result, certificate date, issuing enchanter, validity period, and revocation fields. `IsValid()` helper accounts for both revocation and expiry.
- `AuthRequestWorkflow` codeunit manages all status transitions with appropriate precondition checks. `CertifyRequest()` returns the new certificate number. `GenerateCertificateNo()` uses a request-number-based default; production implementations should wire in a No. Series.
- `ExternalAuthRequestCard` shows workflow action buttons enabled/disabled by status, with a certificate FactBox subpage.
- Integration events for authentication (OnBeforeStartAuthReview, OnBeforeCertifyAuthRequest, etc.) are not included in this wave — the subscriber stubs noted as GAP-002/GAP-003 are owned by the Thorin and Weltina agents respectively and excluded per instructions.

---

## GAP-011 — Bulk Institutional Orders

**Status:** Complete

**Description:** Added InstitutionalAccount, BulkOrderHeader, BulkOrderLine, and VolumePricingTier data structures so Delyra can accept and manage large-scale institutional enchantment commissions from governments, guilds, and academies.

### Files Created

| File | Object | ID |
|------|--------|----|
| `src/BulkInstitutional/InstitutionalAccountType.Enum.al` | `enum 60012 InstitutionalAccountType` | 60012 |
| `src/BulkInstitutional/InstitutionalAccountStatus.Enum.al` | `enum 60013 InstitutionalAccountStatus` | 60013 |
| `src/BulkInstitutional/BulkOrderStatus.Enum.al` | `enum 60016 BulkOrderStatus` | 60016 |
| `src/BulkInstitutional/BulkOrderLineStatus.Enum.al` | `enum 60017 BulkOrderLineStatus` | 60017 |
| `src/BulkInstitutional/VolumePricingTier.Table.al` | `table 60015 VolumePricingTier` | 60015 |
| `src/BulkInstitutional/InstitutionalAccount.Table.al` | `table 60016 InstitutionalAccount` | 60016 |
| `src/BulkInstitutional/BulkOrderHeader.Table.al` | `table 60017 BulkOrderHeader` | 60017 |
| `src/BulkInstitutional/BulkOrderLine.Table.al` | `table 60018 BulkOrderLine` | 60018 |
| `src/BulkInstitutional/VolumePricingTierList.Page.al` | `page 60056 VolumePricingTierList` | 60056 |
| `src/BulkInstitutional/InstitutionalAccountCard.Page.al` | `page 60057 InstitutionalAccountCard` | 60057 |
| `src/BulkInstitutional/InstitutionalAccountList.Page.al` | `page 60058 InstitutionalAccountList` | 60058 |
| `src/BulkInstitutional/BulkOrderLines.Page.al` | `page 60059 BulkOrderLines` | 60059 |
| `src/BulkInstitutional/BulkOrderCard.Page.al` | `page 60060 BulkOrderCard` | 60060 |
| `src/BulkInstitutional/BulkOrderList.Page.al` | `page 60061 BulkOrderList` | 60061 |

### Implementation Notes

- All objects placed in `DelyraEnchantmentRefreshServices` as the worklist's `suggestedObjects` all reference that extension. No NimbusManufacturing changes were needed.
- `VolumePricingTier` includes a `FindTierForQuantity()` helper for programmatic discount lookups.
- `BulkOrderHeader.Confirm()` validates required fields and transitions to Confirmed. `RecalculateTotalValue()` sums all line values and is called automatically from `BulkOrderLine` OnValidate triggers.
- `BulkOrderCard` includes an `ApplyTierDiscounts` action that propagates the pricing tier discount percentage to all draft lines.
- `BulkOrderLine` uses `EnchantmentType` via `TableRelation` (requires `using Nubimancy.EnchantRefresh.CoreModel`).
- No credit limit enforcement on order creation is implemented in this wave — that check should be added when a billing/payment integration is in place.

---

## GAP-046 — Hazardous Cargo / Dangerous Materials Classification

**Status:** Complete

**Description:** Added a DangerousMaterialClass classification system with handling protocols and a certification checker that blocks refresh order confirmation when the assigned enchanter lacks required specialist credentials.

### Files Created

| File | Object | ID |
|------|--------|----|
| `src/HazardousMaterials/DangerousMaterialClass.Enum.al` | `enum 60018 DangerousMaterialClass` | 60018 |
| `src/HazardousMaterials/MaterialPotencyRecordDanger.TableExt.al` | `tableextension 60006 MaterialPotencyRecordDangerExt` | 60006 |
| `src/HazardousMaterials/HandlingProtocol.Table.al` | `table 60019 HandlingProtocol` | 60019 |
| `src/HazardousMaterials/HandlingProtocolList.Page.al` | `page 60062 HandlingProtocolList` | 60062 |
| `src/HazardousMaterials/MaterialCertificationChecker.Codeunit.al` | `codeunit 60023 MaterialCertificationChecker` | 60023 |
| `src/HazardousMaterials/HazardousIntegrationEvents.Codeunit.al` | `codeunit 60024 HazardousIntegrationEvents` | 60024 |

### Implementation Notes

- `DangerousMaterialClass` enum has 5 values: Inert, MildlyUnstable, Volatile, ExtremeDanger, ContainedCurse.
- `MaterialPotencyRecordDanger.TableExt.al` adds `PTEDangerousMaterialClass` (field 80) to `MaterialPotencyRecord`. Extension field uses the PTE prefix per architecture conventions.
- `HandlingProtocol` maps one danger class to required handling steps, containment type, and a specialist certification code. The `GetProtocolForClass()` helper simplifies lookups by callers.
- `MaterialCertificationChecker.CheckOrderCertifications()` is designed to be called from the Confirm action on `RefreshOrderWorkspace` (existing page — not modified). Inert and MildlyUnstable materials pass without a certification check. Volatile and above require a matching `HandlingProtocol` to be defined and the assigned enchanter to hold `SpecialistCertificationRequired`.
- `EnchanterHoldsCertification()` raises `HazardousIntegrationEvents.OnCheckEnchanterCertification` so NimbusCore GuildCertification can supply real data via event subscriber. The default (no subscriber) is fail-safe: denies certification, which blocks the confirmation. Test apps must subscribe to unlock orders in automated tests.
- The `HandlingProtocolList` page uses danger class styling (Unfavorable for ExtremeDanger/ContainedCurse, Attention for Volatile).
- Wiring the certification check into the existing `RefreshOrderWorkspace` Confirm action requires modifying that page — which is an existing file. This wiring is intentionally left for the developer to add in a controlled edit to the existing file, to respect the "write new files only" constraint. A comment in `MaterialCertificationChecker` documents the intended call site.

---

## ID Collision Resolution Note

Several ID collisions were discovered mid-implementation due to pre-existing files in `src/Provenance/` and `src/Integration/Inbound/` that were not visible in the initial file scan (only the top-level `src/` modules were returned first). All collisions were resolved before completion:

- `enum 60010` was in use by `ProvenanceCertificationStatus` → `AuthRequestStatus` reassigned to **60011**
- `enum 60014` was in use by `InboundServiceRequestType` → `BulkOrderLineStatus` reassigned to **60017**
- `enum 60015` was in use by `InboundServiceRequestStatus` → `DangerousMaterialClass` reassigned to **60018**
- `page 60055` was in use by `InboundServiceRequestList` → `VolumePricingTierList` reassigned to **60056**

Final ID registry (new objects only) is confirmed conflict-free across all object types.
