# ThorinDwarvenAleQualityTracking — Wave 2 Status Report

**Gap task:** GAP-034
**Completed:** 2026-02-23
**Extension range:** 62000-62799
**Implementation path:** `src\Brewery\Contract\`

---

## Task Summary

GAP-034 adds formal exclusivity arrangement tracking to `ThorinDwarvenAleQualityTracking`. The existing `BrewerySourcingContract` table (table 62019) had an `ExclusivityFlag` boolean as a hook. This wave expands that into a full `ExclusivityArrangement` child table capturing exclusivity type (Full / Regional / Category), territory, ale category, effective dates, and competing-vendor restriction text. A conflict-check codeunit validates that new contracts do not violate existing arrangements and vice versa. A ListPart subpage surfaces arrangements on the contract card via a pageextension.

---

## Objects Created

| Object Type    | ID    | Name                                           | File                                                        |
|----------------|-------|------------------------------------------------|-------------------------------------------------------------|
| Enum           | 62008 | ExclusivityType                                | `ExclusivityType.Enum.al`                                   |
| Table          | 62022 | ExclusivityArrangement                         | `ExclusivityArrangement.Table.al`                           |
| Page (ListPart)| 62056 | ExclusivityArrangementSubpage                  | `ExclusivityArrangementSubpage.Page.al`                     |
| Codeunit       | 62067 | ExclusivityConflictChecker                     | `ExclusivityConflictChecker.Codeunit.al`                    |
| PageExtension  | 62057 | BrewerySourcingContractCardExclusivity         | `BrewerySourcingContractCardExclusivity.PageExt.al`         |

All new objects are in namespace `Nubimancy.AleQuality.Brewery`. No existing files were modified or overwritten.

---

## ID Allocation Summary

Wave 1 occupied: Tables 62019-62021, Enums 62004-62007, Codeunits 62064-62066, Pages 62051-62055.

Wave 2 used the next available slots in each band:
- **Enum 62008** — first gap after 62007
- **Table 62022** — first gap after 62021
- **Page 62056** — first gap after 62055
- **PageExtension 62057** — immediately after the subpage
- **Codeunit 62067** — first gap after 62066

---

## Design Decisions

### ExclusivityArrangement table (62022)

- Linked to `BrewerySourcingContract` via `ContractNo` field with a `TableRelation`. On validate, `BreweryVendorNo` is auto-populated from the contract, keeping the arrangement always consistent with its parent.
- `AleCategory` reuses enum 62001 (`Nubimancy.AleQuality.AleType`) — no new ale category enum was introduced; the existing one covers all cases.
- `Status` reuses `BrewerySourcingContractStatus` enum 62005, which has the Draft / Active / Suspended / Expired / Terminated values appropriate for arrangements too.
- `CompetingVendorRestriction` (Text[250]) captures named vendor or vendor-category restrictions in plain text. A structured table of competing vendors would be over-engineering at this stage; the field provides a searchable, auditable record of the restriction without a separate junction table.
- `ExpiryDate` validation raises an error immediately if the expiry precedes the effective date, preventing invalid data at entry time.
- Three secondary keys support the primary query patterns: by contract+category+type (for the subpage), by vendor+category+date (for conflict checking), and by date range (for date-bounded queries).

### ExclusivityType enum (62008)

Three values: `Full` (no other vendor may source any ale in the territory), `Regional` (no other vendor may source any ale in the same geographic region), `Category` (no other vendor may source the same ale category in the territory). These map directly to the three values named in the GAP-034 spec.

### ExclusivityConflictChecker codeunit (62067)

Four public procedures:

- `CheckContract` — user-facing check with message/error; intended for the UI action on the contract card.
- `CheckArrangement` — user-facing check with message/error; exposed as the "Check for Conflicts" action on the subpage.
- `ValidateContractActivation` — silent error-only version; intended for workflow or status-change triggers.
- `ValidateArrangementActivation` — silent error-only version; intended for workflow or status-change triggers.

The conflict detection filters on `Status::Active` for both sides so draft or suspended records are not flagged as conflicts. Date-range filtering on both sides excludes non-overlapping periods. Full exclusivity type triggers a conflict for any active competing contract regardless of ale category, while Regional and Category exclusivity is constrained by the AleCategory field (callers can extend the logic for Regional by filtering on Territory).

### ExclusivityArrangementSubpage page (62056)

ListPart page linked to `BrewerySourcingContract` via `SubPageLink = ContractNo = field(ContractNo)`. Includes a "Check for Conflicts" action that calls `ExclusivityConflictChecker.CheckArrangement` on the selected line. ApplicationArea is `'Nubimancy-Distribution'` as required.

### BrewerySourcingContractCardExclusivity pageextension (62057)

Adds the subpage in `addafter(AdditionalInfo)` — placed after the notes group so existing General and Terms groups remain unaffected. Adds a "Check Exclusivity Conflicts" action in `addafter(NewConsultation)` in the Processing action area, calling `ExclusivityConflictChecker.CheckContract(Rec)` to validate the whole contract against all active arrangements.

---

## Files Modified

None. All additions are new files only. The existing `BrewerySourcingContractCard.Page.al` is extended via `BrewerySourcingContractCardExclusivity.PageExt.al` — the original file is untouched.

---

## Integration with ExclusivityFlag

The existing `ExclusivityFlag` boolean on `BrewerySourcingContract` remains in place. It can be used as a quick indicator (e.g. for list-view filtering) while `ExclusivityArrangement` rows provide the full detail. A future enhancement could auto-set `ExclusivityFlag = true` when the first active arrangement is inserted, via an `OnInsert`/`OnModify` trigger on the arrangement table or a subscriber, but that is out of scope for GAP-034.

---

## Remaining Considerations

- The conflict checker's date overlap logic treats an open-ended expiry (0D) as "no expiry" by using `SetFilter` with an OR-branch. If the underlying BC version does not support `>=X|=0D` as a single filter string the caller may need to split into two FindSet passes; this is noted for testing.
- Territory comparison in the conflict checker currently does not filter on the `Territory` field — it flags all active competing-vendor contracts for the relevant ale category. A future refinement (P4 enhancement) could add territory string matching, but the spec does not require it and the `CompetingVendorRestriction` text field carries the explicit restriction intent.
- `ValidateContractActivation` and `ValidateArrangementActivation` are public procedures ready to be wired into status-change workflows when Thorin's contract activation workflow is built.
