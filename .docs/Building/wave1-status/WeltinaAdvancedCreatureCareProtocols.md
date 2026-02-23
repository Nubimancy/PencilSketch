# WeltinaAdvancedCreatureCareProtocols — Wave 1 Status Report

**Date:** 2026-02-23
**Agent:** Claude Sonnet 4.6

---

## GAP-017: Rehabilitation workflow and discharge/release process

**Status:** Complete

**Files created:**

| File | Object | ID |
|------|--------|----|
| `src/Rehabilitation/RehabStage.Enum.al` | enum RehabStage | 56011 |
| `src/Rehabilitation/DischargeOutcome.Enum.al` | enum DischargeOutcome | 56012 |
| `src/Rehabilitation/RehabilitationCase.Table.al` | table RehabilitationCase | 56011 |
| `src/Rehabilitation/DischargeAssessment.Table.al` | table DischargeAssessment | 56012 |
| `src/Rehabilitation/DischargeAssessments.Page.al` | page DischargeAssessments (ListPart subpage) | 56012 |
| `src/Rehabilitation/RehabilitationCaseCard.Page.al` | page RehabilitationCaseCard | 56011 |

**Notes:**

- `RehabStage` enum has five values in workflow order: Intake → Stabilisation → ActiveRehabilitation → PreRelease → Closed.
- `DischargeOutcome` enum has three values: Released, Transferred, PermanentResident.
- `RehabilitationCase` primary key is `CaseNo.` (Code[20]). Status is an Option field (Open, OnHold, Discharged, Cancelled) because no separate status enum was specified.
- `DischargeAssessment` has a `TableRelation` back to `RehabilitationCase.CaseNo.`. Multiple assessments per case are supported (a case may have several assessments before final discharge).
- `RehabilitationCaseCard` embeds `DischargeAssessments` as a ListPart subpage with `SubPageLink = CaseNo.`. Two workflow actions are provided: **Advance Stage** (steps through the enum sequence) and **Discharge** (requires PreRelease stage, sets Status = Discharged and Stage = Closed).
- `DischargeAssessments` (ListPart) includes a **New Assessment** action that seeds `CaseNo.` and today's date automatically.
- Namespace: `Nubimancy.CreatureCare.Rehabilitation` — new module folder `/Rehabilitation/`.

---

## GAP-041: ResearchProject–WardenMission junction table and FactBoxes

**Status:** Complete (cross-extension — touches both WeltinaAdvancedCreatureCareProtocols and WeltinaMultiHabitatManagement)

**Files created in WeltinaAdvancedCreatureCareProtocols:**

| File | Object | ID |
|------|--------|----|
| `src/Research/ResearchProjectMission.Table.al` | table ResearchProjectMission | 56013 |
| `src/Research/ResearchProjectMissionFactBox.Page.al` | page ResearchProjectMissionFactBox (ListPart) | 56013 |

**Files created in WeltinaMultiHabitatManagement:**

| File | Object | ID |
|------|--------|----|
| `src/Research/LinkedResearchProjectsFactBox.Page.al` | page LinkedResearchProjectsFactBox (ListPart) | 58011 |
| `src/Warden/WardenMissionResearchExt.PageExt.al` | pageextension WardenMissionResearchExt | 58011 |

**Notes:**

- `ResearchProjectMission` is a junction table with composite PK (`ResearchProjectNo.`, `WardenMissionNo.`). Both fields carry `TableRelation` to `ResearchProject.Code` (MultiHabitat) and `WardenMission.MissionNo.` (MultiHabitat) respectively.
- `ResearchProjectMissionFactBox` (in AdvancedCreatureCareProtocols) lists linked missions for a given ResearchProject. It includes a **Link Mission** action that seeds the project number. Filtering is done via `SubPageLink` from the consuming page.
- `LinkedResearchProjectsFactBox` (in MultiHabitatManagement) lists linked research projects for a given WardenMission. It is intentionally read-only (no insert action) — links are managed from the ResearchProject side via the AdvancedCreatureCareProtocols FactBox.
- `WardenMissionResearchExt` is a `pageextension` on `Warden Mission Management` that uses `addlast(FactBoxes)` to place `LinkedResearchProjectsFactBox` with `SubPageLink = WardenMissionNo. = field("Mission No.")`.
- The junction table lives in WeltinaAdvancedCreatureCareProtocols (namespace `Nubimancy.CreatureCare.Research`) per the worklist specification, with the MultiHabitat side only carrying the FactBox page and the pageextension.
- Cross-extension `using` statements reference both namespaces as needed.

---

## Issues and Observations

- No existing card page for `WardenMission` was found — the worklist describes a FactBox for "the WardenMission card" but the current codebase only has `WardenMissionManagement` (a List page). The pageextension targets the List page, which is consistent with where warden mission detail is surfaced in the existing UI. If a dedicated WardenMission Card page is built later, the pageextension target should be updated.
- `RehabilitationCaseCard` uses `ApplicationArea = 'Nubimancy-Conservation'` on all fields per the project convention. The `DischargeAssessments` subpage uses the same ApplicationArea.
- Object IDs chosen are the next sequential values after the existing highest IDs in each range (56,010 and 58,010), well within the allocated ranges (56,000–56,799 and 58,000–58,799).
