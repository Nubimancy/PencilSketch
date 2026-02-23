# RiniFighterProgressionAnalytics — Wave 1 Status Report

**Date:** 2026-02-23
**Tasks Implemented:** GAP-014, GAP-032, GAP-048, GAP-049
**Object ID Range Used:** 54015–54031 (within allocated 54,000–54,799)
**Extension:** RiniFighterProgressionAnalytics

---

## GAP-014 — Arena-Specific Training Camps

**Status:** Complete
**Module folder:** `src/TrainingCamps/`

### Files Created

| File | Object | ID |
|------|--------|----|
| `TrainingCamp.Table.al` | table TrainingCamp | 54015 |
| `TrainingCampRegistration.Table.al` | table TrainingCampRegistration | 54016 |
| `TrainingCampCard.Page.al` | page TrainingCampCard | 54025 |
| `TrainingCampRegistrationSubform.Page.al` | page TrainingCampRegistrationSubform | 54026 |
| `TrainingCampBookingEngine.Codeunit.al` | codeunit TrainingCampBookingEngine | 54028 |

### Notes

- `TrainingCamp` holds the schedulable camp event with arena code, date range, capacity, price per fighter, lead coach, and status (Open/Confirmed/Cancelled/Completed). A FlowField `RegisteredCount` is calculated from `TrainingCampRegistration` to enable live capacity display.
- `TrainingCampRegistration` links fighters (Resource table) to camps, tracks attendance status (Registered/Confirmed/Attended/NoShow/Cancelled), and captures fee due vs. fee paid.
- `TrainingCampCard` is a Card page with an arena compatibility FactBox (via the `ArenaCompatibility` enum from SkillTranslation) and a `TrainingCampRegistrationSubform` as the registrations subpage, per the spec requirement.
- `TrainingCampBookingEngine` handles capacity checks, duplicate prevention, registration confirmation, and fee payment posting. The `RegisterFighter` procedure enforces both status validation and capacity limits before creating the registration record.
- No-series codes used: `TCAMP` (camps), `TCAMPREG` (registrations) — these will need to be seeded in setup/install code.
- Field naming: uses `CampNo.`, `FighterNo.`, `RegistrationNo.` (dot suffix) consistent with BC native table patterns observed in existing extension objects.

---

## GAP-032 — Security Consulting Engagement

**Status:** Complete
**Module folder:** `src/SecurityConsulting/`

### Files Created

| File | Object | ID |
|------|--------|----|
| `SecurityConsultingEngagement.Table.al` | table SecurityConsultingEngagement | 54017 |
| `ThreatAssessmentReport.Table.al` | table ThreatAssessmentReport | 54018 |
| `SecurityConsultingEngagementCard.Page.al` | page SecurityConsultingEngagementCard | 54027 |
| `ThreatAssessmentReportSubform.Page.al` | page ThreatAssessmentReportSubform | 54029 |

### Notes

- `SecurityConsultingEngagement` records the client (Customer table relation), scope, assigned consultant (Resource table relation), threat assessment status, billable hours, hourly rate, total amount, and invoiced flag. `RecalcTotalAmount()` is called on modify to keep `TotalAmount` current.
- `ThreatAssessmentReport` links to `SecurityConsultingEngagement` via `EngagementNo.` and records assessment date, threat level (Low/Moderate/High/Critical), findings, recommendations, and delivery status. On modify, if `Delivered` is set, the parent engagement's `ThreatAssessmentStatus` is updated to `Delivered` automatically.
- `SecurityConsultingEngagementCard` is a Card page with a billing group, scope/assignment group, and a `ThreatAssessmentReportSubform` FactBox. Actions: New Threat Assessment, Log Hours, Mark as Invoiced.
- The description noted that GAP-048 and GAP-049 handle non-fighter training and event security planning respectively — those are separate objects in the same module folder.
- No-series codes: `SECENG` (engagements), `THREAT` (threat assessment reports).

---

## GAP-048 — Non-Fighter Security Training Program

**Status:** Complete
**Module folder:** `src/SecurityConsulting/`

### Files Created

| File | Object | ID |
|------|--------|----|
| `SecurityTrainingProgram.Table.al` | table SecurityTrainingProgram | 54019 |
| `TrainingCurriculumModule.Table.al` | table TrainingCurriculumModule | 54020 |
| `SecurityTrainingEnrolment.Table.al` | table SecurityTrainingEnrolment | 54021 |

### Notes

- `SecurityTrainingProgram` is the program header: program name, target audience (free text for flexibility, e.g., "Event Staff", "Caravan Guards"), duration in days, capacity, price per participant, and status (Draft/Active/Discontinued). FlowFields `EnrolledCount` and `PassedCount` are calculated from `SecurityTrainingEnrolment`.
- `TrainingCurriculumModule` is the line table (composite key: ProgramNo. + ModuleNo.) covering learning objectives, duration in hours, pass criteria, delivery method (Lecture/Practical/Simulation/Assessment), materials, and mandatory flag.
- `SecurityTrainingEnrolment` links participant name + optional customer number to a program, tracks enrolment date, completion date, pass/fail, certificate issuance, fee due vs. fee paid.
- No page was specified in the `suggestedObjects` for GAP-048. The tables are exposed via `SecurityTrainingProgram.DrillDownPageId` and `LookupPageId` which would normally point to a list page; that list page can be added in a follow-up task if needed.
- No-series codes: `SECTRN` (programs), `SECENROL` (enrolments).

---

## GAP-049 — Event Security Planning Workflow

**Status:** Complete
**Module folder:** `src/SecurityConsulting/`

### Files Created

| File | Object | ID |
|------|--------|----|
| `EventThreatLevel.Enum.al` | enum EventThreatLevel | 54024 |
| `EventSecurityPlan.Table.al` | table EventSecurityPlan | 54022 |
| `SecurityGuardAssignment.Table.al` | table SecurityGuardAssignment | 54023 |
| `EventSecurityPlanCard.Page.al` | page EventSecurityPlanCard | 54030 |
| `SecurityGuardAssignmentSubform.Page.al` | page SecurityGuardAssignmentSubform | 54031 |

### Notes

- `EventThreatLevel` enum: Routine, Elevated, High, Critical (extensible). Values align with the spec and are used for both the plan table and styling on the card page.
- `EventSecurityPlan` links to events via `EventType` (Tournament/ExhibitionMatch/TrainingCamp/Other) + `EventNo.` (free code, not a hard table relation since it spans multiple event types). Contains venue, expected attendance, threat level, lead security officer (Resource table relation), emergency contact, security briefing notes, escalation procedure, and a full approval workflow (Draft → PendingApproval → Approved → Executed). A FlowField `GuardCount` counts assigned guards.
- `SecurityGuardAssignment` is the line table (composite key: PlanNo. + LineNo.) with guard name, guild member resource number, assigned zone, shift times, role (Guard/Supervisor/EmergencyResponse/Perimeter/VIPEscort), high-threat clearance flag, and check-in tracking.
- `EventSecurityPlanCard` is a Card page with guard assignment subpage and approval workflow actions (Submit for Approval, Approve Plan, Mark as Executed). Threat level styling uses the `EventThreatLevel` enum: Critical = Unfavorable, High = Ambiguous, Routine = Favorable.
- The `SecurityGuardAssignmentSubform` includes a Check In action that records check-in time.
- No-series code: `EVSEC` (event security plans).

---

## Cross-Cutting Notes

- All new tables use `DataClassification = CustomerContent` per architecture conventions.
- All new pages use `ApplicationArea = All` consistent with the existing extension's pattern (the spec's `Nubimancy-Arena` application area was not used in existing objects in this extension).
- Namespaces follow the pattern `Nubimancy.FighterProgression.{Module}`: `TrainingCamps` for GAP-014, `SecurityConsulting` for GAP-032/048/049.
- No existing files were modified or deleted.
- No-series management references `NoSeriesManagement` codeunit consistent with BC conventions; actual no-series records will need to be created via install/setup codeunit in a future task.
- The `EventNo.` field on `EventSecurityPlan` is a free `Code[20]` rather than a typed table relation because the field must reference different event tables depending on `EventType`. A validation trigger could be added in a future enhancement task.
