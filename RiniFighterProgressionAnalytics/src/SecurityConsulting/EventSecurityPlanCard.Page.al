namespace Nubimancy.FighterProgression.SecurityConsulting;

page 54030 EventSecurityPlanCard
{
    ApplicationArea = All;
    Caption = 'Event Security Plan';
    PageType = Card;
    AboutTitle = 'Plan Event Security Operations';
    AboutText = 'Create and manage security plans for tournaments, exhibition matches, and training camps. Assign guards to zones, set threat levels, and track approval status. High and Critical threat events require cleared personnel.';
    SourceTable = EventSecurityPlan;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(PlanNo.; Rec.PlanNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the plan number.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the plan status.';
                    StyleExpr = StatusStyle;
                }
                field(EventType; Rec.EventType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of event.';
                }
                field(EventNo.; Rec.EventNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event reference number.';
                }
                field(EventDescription; Rec.EventDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event description.';
                }
                field(Venue; Rec.Venue)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event venue.';
                }
                field(EventDate; Rec.EventDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event date.';
                }
                field(ExpectedAttendance; Rec.ExpectedAttendance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected attendance.';
                }
            }
            group(ThreatAndCommand)
            {
                Caption = 'Threat & Command';

                field(ThreatLevel; Rec.ThreatLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the threat level.';
                    StyleExpr = ThreatStyle;
                }
                field(LeadSecurityOfficerNo.; Rec.LeadSecurityOfficerNo.)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lead security officer resource number.';
                }
                field(LeadSecurityOfficer; Rec.LeadSecurityOfficer)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lead security officer.';
                }
                field(EmergencyContact; Rec.EmergencyContact)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the emergency contact.';
                }
                field(EmergencyContactPhone; Rec.EmergencyContactPhone)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the emergency contact phone number.';
                }
                field(GuardCount; Rec.GuardCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of guards assigned.';
                }
            }
            group(Protocols)
            {
                Caption = 'Protocols';

                field(SecurityBriefingNotes; Rec.SecurityBriefingNotes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies the security briefing notes.';
                }
                field(EscalationProcedure; Rec.EscalationProcedure)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies the escalation procedure.';
                }
            }
            group(Approval)
            {
                Caption = 'Approval';

                field(Approved; Rec.Approved)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the plan is approved.';
                }
                field(ApprovedBy; Rec.ApprovedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who approved the plan.';
                }
                field(ApprovalDate; Rec.ApprovalDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the approval date.';
                }
            }
        }
        area(FactBoxes)
        {
            part(GuardAssignments; SecurityGuardAssignmentSubform)
            {
                ApplicationArea = All;
                Caption = 'Guard Assignments';
                SubPageLink = PlanNo. = field(PlanNo.);
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SubmitForApproval)
            {
                ApplicationArea = All;
                Caption = 'Submit for Approval';
                Image = SendApprovalRequest;
                ToolTip = 'Submit this security plan for approval.';
                Enabled = Rec.Status = Rec.Status::Draft;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::PendingApproval);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(ApprovePlan)
            {
                ApplicationArea = All;
                Caption = 'Approve Plan';
                Image = Approve;
                ToolTip = 'Approve this event security plan.';
                Enabled = Rec.Status = Rec.Status::PendingApproval;

                trigger OnAction()
                begin
                    Rec.Approved := true;
                    Rec.ApprovalDate := WorkDate();
                    Rec.ApprovedBy := UserId();
                    Rec.Validate(Status, Rec.Status::Approved);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(MarkExecuted)
            {
                ApplicationArea = All;
                Caption = 'Mark as Executed';
                Image = Completed;
                ToolTip = 'Mark this security plan as executed after the event.';
                Enabled = Rec.Status = Rec.Status::Approved;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Executed);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(SubmitForApprovalRef; SubmitForApproval) { }
            actionref(ApprovePlanRef; ApprovePlan) { }
            actionref(MarkExecutedRef; MarkExecuted) { }
        }
    }

    var
        StatusStyle: Text;
        ThreatStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Approved, Rec.Status::Executed:
                StatusStyle := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            Rec.Status::PendingApproval:
                StatusStyle := 'Ambiguous';
            else
                StatusStyle := 'Standard';
        end;

        case Rec.ThreatLevel of
            Rec.ThreatLevel::Critical:
                ThreatStyle := 'Unfavorable';
            Rec.ThreatLevel::High:
                ThreatStyle := 'Ambiguous';
            Rec.ThreatLevel::Routine:
                ThreatStyle := 'Favorable';
            else
                ThreatStyle := 'Standard';
        end;
    end;
}
