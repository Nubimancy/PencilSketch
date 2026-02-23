# DelyraEnchantmentRefreshServices — Wave 2 Status Report

**Date completed:** 2026-02-23
**Wave:** 2
**Tasks implemented:** GAP-028, GAP-029
**Extension:** `DelyraEnchantmentRefreshServices` (object range 60,000–60,799)

---

## Summary

Wave 2 adds fraud reporting and expert witness case management to the Authentication module, both previously blocked by GAP-009. All objects are in `src/Authentication/` alongside the Wave 1 authentication objects they depend on.

---

## GAP-028 — Fraud Reporting

**Gap addressed:** No fraud reporting workflow or public awareness campaign tracking.

### Objects created

| Type | ID | Name | File |
|------|----|------|------|
| Enum | 60019 | `FraudCaseStatus` | `FraudCaseStatus.Enum.al` |
| Table | 60034 | `FraudReport` | `FraudReport.Table.al` |
| Page | 60063 | `FraudReportList` | `FraudReportList.Page.al` |
| Page | 60064 | `FraudReportCard` | `FraudReportCard.Page.al` |

### Design notes

- `FraudReport` links to `ExternalAuthRequest` via `AuthRequestNo`. A validation trigger enforces that only Rejected or Revoked requests can be linked — fraud is only reportable after an authentication request has failed.
- `FraudCaseStatus` enum values: `Reported` → `UnderInvestigation` → `ConfirmedFraud` → `PublicNoticeIssued` (or `Dismissed` from any active state). This drives the card action enablement.
- `PublicAwarenessNotice` (Boolean) flag is set automatically by `IssuePublicNotice()` on the table. Manual editing of the flag is blocked on the page — the action is the only path to setting it.
- `IssuePublicNotice()` requires `CaseStatus = ConfirmedFraud` before it will proceed. It sets the flag, records `PublicNoticeDate`, writes `PublicNoticeSummary`, and advances status to `PublicNoticeIssued` — all in one operation.
- Card workflow actions: Start Investigation → Confirm Fraud → Issue Public Notice (or Dismiss at any open stage). All actions are guarded by `Enabled` expressions and confirm dialogs for irreversible steps.
- Navigation action on the card links directly to `ExternalAuthRequestCard` for the source request.
- List page sorts by `CaseStatus, FiledDate`; color-coding applied via `StyleExpr` — ConfirmedFraud/PublicNoticeIssued = Unfavorable (red), UnderInvestigation = Attention (yellow), Dismissed = Favorable (green).

---

## GAP-029 — Expert Witness Case Management

**Gap addressed:** No expert witness case management.

### Objects created

| Type | ID | Name | File |
|------|----|------|------|
| Enum | 60020 | `TestimonyStatus` | `TestimonyStatus.Enum.al` |
| Table | 60035 | `ExpertWitnessCase` | `ExpertWitnessCase.Table.al` |
| Table | 60036 | `ExpertWitnessCaseItem` | `ExpertWitnessCaseItem.Table.al` |
| Page | 60065 | `ExpertWitnessCaseItems` (ListPart) | `ExpertWitnessCaseItems.Page.al` |
| Page | 60066 | `ExpertWitnessCaseCard` | `ExpertWitnessCaseCard.Page.al` |
| Page | 60067 | `ExpertWitnessCaseList` | `ExpertWitnessCaseList.Page.al` |

### Design notes

- `ExpertWitnessCase` is the header table. Fields include: `CaseNo`, `DisputeReference`, `RequestingParty`, `CaseDate`, `ClosedDate`, `TestimonyStatus`, `AgreedFee`, `Invoiced`, `InvoicedDate`, `CaseSummary`, `Notes`.
- `ExpertWitnessCaseItem` is the line table (PK: `CaseNo` + `LineNo`). Each line links an `ExternalAuthRequest` as an evidence item, carries a free-text `ItemDescription`, and stores `AssessmentConclusion` — Delyra's expert finding per disputed item. A flow-through `AuthRequestStatus` field is refreshed via `RefreshFromAuthRequest()` to surface the linked request's current status without leaving the lines subpage.
- `TestimonyStatus` enum values: `Engaged` → `InPreparation` → `StatementSubmitted` → `TestimonyGiven` → `CaseClosed`. Transitions are enforced by table procedures `CloseCase()` (requires `TestimonyGiven` or `StatementSubmitted`) and card action guards.
- Fee tracking: `AgreedFee` (Decimal), `Invoiced` (Boolean), `InvoicedDate` (Date). `MarkInvoiced()` procedure enforces that a non-zero `AgreedFee` is present before the flag can be set. The "Mark as Invoiced" action is guarded by `not Invoiced and (AgreedFee > 0)`.
- Card page embeds `ExpertWitnessCaseItems` as an inline ListPart subpage linked by `CaseNo`. A fee summary FactBox group shows `AgreedFee` and `Invoiced` at a glance.
- Card workflow actions: Begin Preparation → Submit Statement → Record Testimony Given → Close Case. Each is enabled only at the appropriate `TestimonyStatus` value. Mark as Invoiced is available whenever the fee is set and not yet invoiced, independent of testimony status.
- The subpage `ExpertWitnessCaseItems` includes a "Refresh Auth Statuses" bulk action that iterates all lines for the current case and calls `RefreshFromAuthRequest()` on each.

---

## ID registry — objects added this wave

### Enums
| ID | Name |
|----|------|
| 60019 | `FraudCaseStatus` |
| 60020 | `TestimonyStatus` |

### Tables
| ID | Name |
|----|------|
| 60034 | `FraudReport` |
| 60035 | `ExpertWitnessCase` |
| 60036 | `ExpertWitnessCaseItem` |

### Pages
| ID | Name |
|----|------|
| 60063 | `FraudReportList` |
| 60064 | `FraudReportCard` |
| 60065 | `ExpertWitnessCaseItems` (ListPart) |
| 60066 | `ExpertWitnessCaseCard` |
| 60067 | `ExpertWitnessCaseList` |

---

## Conventions compliance

- Namespace: `Nubimancy.EnchantRefresh.Authentication` — matches all Wave 1 authentication objects.
- `DataClassification = CustomerContent` on all custom tables.
- `ApplicationArea = All` on all page fields — consistent with Wave 1 authentication pages.
- Object names: PascalCase, no vendor prefix, no quoted names.
- Field names: PascalCase, no spaces, no special characters.
- File names: `ObjectName.ObjectType.al`.
- No objects overwrite existing files.

---

## Dependencies satisfied

Both GAP-028 and GAP-029 depend on GAP-009 (Wave 1 authentication objects). All required Wave 1 objects were confirmed present before implementation:

- `ExternalAuthRequest` table (60013) — referenced as FK in `FraudReport` and `ExpertWitnessCaseItem`
- `AuthRequestStatus` enum (60011) — used as flow-through field type in `ExpertWitnessCaseItem`
- `ExternalAuthRequestCard` page (60051) — linked as navigation target from `FraudReportCard`
- `AuthenticationCertificate` table (60014) — not directly used but validates Wave 1 is complete
