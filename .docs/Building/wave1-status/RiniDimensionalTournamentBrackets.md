# RiniDimensionalTournamentBrackets - Wave 1 Build Status

**Date:** 2026-02-23
**Extension:** RiniDimensionalTournamentBrackets (Object range: 53,000-53,799)
**Tasks completed:** GAP-013, GAP-031

---

## GAP-013: Exhibition Matches

**Title:** Add ExhibitionMatch table with ExhibitionType enum and fundraising fields

### Files Created

| File | Object | ID | Description |
|------|--------|----|-------------|
| `src/Exhibition/ExhibitionType.Enum.al` | `enum 53050 ExhibitionType` | 53050 | Four values: CrossArenaChampion, CulturalFestival, Charity, CorporateSponsored |
| `src/Exhibition/ExhibitionStatus.Enum.al` | `enum 53052 ExhibitionStatus` | 53052 | Five values: Draft, Confirmed, InProgress, Completed, Cancelled |
| `src/Exhibition/ExhibitionMatch.Table.al` | `table 53050 ExhibitionMatch` | 53050 | Core entity with fighter A/B contacts, arena, event date, status, fundraising fields (Target, Actual, Beneficiary), sponsor name, linked event |
| `src/Exhibition/ExhibitionMatchList.Page.al` | `page 53050 ExhibitionMatchList` | 53050 | List page; filterable by ExhibitionType (Charity, Corporate Sponsored); conditional fundraising FactBox |
| `src/Exhibition/ExhibitionMatchCard.Page.al` | `page 53051 ExhibitionMatchCard` | 53051 | Card page with conditional Fundraising group (visible when Charity) and Sponsorship group (visible when CorporateSponsored); workflow actions for Confirm, Start, Complete, Cancel |
| `src/Exhibition/ExhibitionFundraisingFactBox.Page.al` | `page 53053 ExhibitionFundraisingFactBox` | 53053 | FactBox showing target, actual, progress %, and beneficiary; progress styled Favorable/Ambiguous/Unfavorable by threshold |

### Notes
- `ExhibitionMatch` links to `ArenaProfile.Code` (TableRelation) and `"Event Header"."No."` for optional event linkage via `LinkedEventNo`.
- `FighterAContactNo` and `FighterBContactNo` both use `TableRelation = Contact."No."` consistent with `MatchRecord`.
- Fundraising fields are structurally available on all ExhibitionType values but the page groups and FactBox are conditionally visible — only when `ExhibitionType = Charity`.
- Sponsorship group on the card is visible only when `ExhibitionType = CorporateSponsored`.
- Status workflow actions use `Enabled` guards to enforce valid transitions.

---

## GAP-031: The Peak Championship Award Tracking

**Title:** Add ChampionshipAward table for prize purse and title tracking

### Files Created

| File | Object | ID | Description |
|------|--------|----|-------------|
| `src/Championship/ChampionshipAwardType.Enum.al` | `enum 53051 ChampionshipAwardType` | 53051 | Four values: Belt, Purse, Trophy, HonoraryTitle |
| `src/Championship/ChampionshipAward.Table.al` | `table 53051 ChampionshipAward` | 53051 | Award entity with TournamentNo (→ Event Header), FighterContactNo (→ Contact), AwardType, PurseAmount, CurrencyCode, PresentationDate, Presented flag |
| `src/Championship/AwardIssuanceHandler.Codeunit.al` | `codeunit 53051 AwardIssuanceHandler` | 53051 | Creates ChampionshipAward records on tournament close; finds final-round winner from MatchRecord; guards against duplicate issuance; exposes `IssueAwardsForTournament`, `IssueBeltAward`, `IssuePurseAward`, `MarkAsPresented` |
| `src/Championship/ChampionshipAwardList.Page.al` | `page 53052 ChampionshipAwardList` | 53052 | List page for reviewing all issued awards by tournament and fighter; actions for Issue Awards, Mark as Presented, Filter by Tournament, Filter Pending |

### Notes
- `TournamentNo` uses `TableRelation = "Event Header"."No."` to link to the existing Nimbus Exhibition event document.
- `AwardIssuanceHandler.IssueAwardsForTournament` resolves the winner by finding the last (highest-round) `MatchRecord` for the tournament and reading `WinnerContactNo`. This correctly honours the existing `MatchResultProcessor` winner-determination logic.
- `AwardIssuanceHandler.AwardsAlreadyIssued` guards against double-issuance: calling `IssueAwardsForTournament` on a tournament that already has awards raises an error.
- `GenerateAwardNo` produces deterministic codes (e.g. `T0001-BLT`) within the 20-character Code limit.
- `CurrencyCode` references the standard BC `Currency` table.

---

## Object ID Summary

| ID | Object |
|----|--------|
| enum 53050 | ExhibitionType |
| enum 53051 | ChampionshipAwardType |
| enum 53052 | ExhibitionStatus |
| table 53050 | ExhibitionMatch |
| table 53051 | ChampionshipAward |
| page 53050 | ExhibitionMatchList |
| page 53051 | ExhibitionMatchCard |
| page 53052 | ChampionshipAwardList |
| page 53053 | ExhibitionFundraisingFactBox |
| codeunit 53051 | AwardIssuanceHandler |

All IDs fall within the allocated range 53,000-53,799 and do not collide with any pre-existing objects.
