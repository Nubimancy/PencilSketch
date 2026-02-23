namespace Nubimancy.MultiPlanar.Apprenticeship;

page 59010 ApprenticeRegistrationCard
{
    Caption = 'Apprentice Registration Card';
    PageType = Card;
    SourceTable = ApprenticeRegistration;
    ApplicationArea = 'Nubimancy-Workshop';
    AboutTitle = 'Manage enchanting apprenticeships';
    AboutText = 'Register and manage multi-year enchanting apprenticeships. Track programme tier, supervising enchanter, progression stages, pocket dimension supervision sessions, and programme completion with NimbusCore certification issuance.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(RegistrationNo; Rec.RegistrationNo)
                {
                    Caption = 'Registration No.';
                    ToolTip = 'Specifies the unique registration number.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(GuildCode; Rec.GuildCode)
                {
                    Caption = 'Guild Code';
                    ToolTip = 'Specifies the guild the apprentice belongs to.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(GuildMemberNo; Rec.GuildMemberNo)
                {
                    Caption = 'Guild Member No.';
                    ToolTip = 'Specifies the guild member enrolled as an apprentice.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(ApprenticeName; Rec.ApprenticeName)
                {
                    Caption = 'Apprentice Name';
                    ToolTip = 'Specifies the name of the apprentice.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current status of the apprenticeship.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    StyleExpr = StatusStyle;
                }
            }
            group(Programme)
            {
                Caption = 'Programme';

                field(ProgrammeTier; Rec.ProgrammeTier)
                {
                    Caption = 'Programme Tier';
                    ToolTip = 'Specifies the tier of the apprenticeship programme.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(CertificationCode; Rec.CertificationCode)
                {
                    Caption = 'Certification Code';
                    ToolTip = 'Specifies the NimbusCore guild certification awarded on completion.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(CertificationIssued; Rec.CertificationIssued)
                {
                    Caption = 'Certification Issued';
                    ToolTip = 'Specifies whether the NimbusCore certification has been issued.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Editable = false;
                }
            }
            group(Supervision)
            {
                Caption = 'Supervision';

                field(SupervisorEnchanterNo; Rec.SupervisorEnchanterNo)
                {
                    Caption = 'Supervisor Enchanter No.';
                    ToolTip = 'Specifies the resource record of the supervising enchanter.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(SupervisorName; Rec.SupervisorName)
                {
                    Caption = 'Supervisor Name';
                    ToolTip = 'Specifies the name of the supervising enchanter.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Editable = false;
                }
                field(TotalSupervisionHours; Rec.TotalSupervisionHours)
                {
                    Caption = 'Total Supervision Hours';
                    ToolTip = 'Specifies total hours worked in pocket dimension sessions.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(ProgressionStagesCompleted; Rec.ProgressionStagesCompleted)
                {
                    Caption = 'Stages Completed';
                    ToolTip = 'Specifies the number of progression stages completed.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(Timeline)
            {
                Caption = 'Timeline';

                field(StartDate; Rec.StartDate)
                {
                    Caption = 'Start Date';
                    ToolTip = 'Specifies the start date of the apprenticeship.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(ExpectedCompletion; Rec.ExpectedCompletion)
                {
                    Caption = 'Expected Completion';
                    ToolTip = 'Specifies the expected completion date.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(ActualCompletionDate; Rec.ActualCompletionDate)
                {
                    Caption = 'Actual Completion Date';
                    ToolTip = 'Specifies the date the programme was actually completed.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(ProgressionLines; ApprenticeProgressionList)
            {
                Caption = 'Progression Stages';
                ApplicationArea = 'Nubimancy-Workshop';
                SubPageLink = RegistrationNo = field(RegistrationNo);
            }
            part(SupervisionLog; SupervisionLogFactBox)
            {
                Caption = 'Supervision Log';
                ApplicationArea = 'Nubimancy-Workshop';
                SubPageLink = RegistrationNo = field(RegistrationNo);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CompleteApprenticeship)
            {
                Caption = 'Complete Programme';
                ToolTip = 'Mark this apprenticeship as completed and issue the NimbusCore guild certification.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Active;

                trigger OnAction()
                var
                    CompletionHandler: Codeunit ApprenticeCompletionHandler;
                begin
                    CompletionHandler.CompleteApprenticeship(Rec.RegistrationNo);
                    CurrPage.Update(false);
                end;
            }
            action(SuspendApprenticeship)
            {
                Caption = 'Suspend';
                ToolTip = 'Suspend this apprenticeship (e.g., medical leave or conduct issue).';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Pause;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Active;

                trigger OnAction()
                var
                    CompletionHandler: Codeunit ApprenticeCompletionHandler;
                begin
                    CompletionHandler.SuspendApprenticeship(Rec.RegistrationNo);
                    CurrPage.Update(false);
                end;
            }
            action(ReactivateApprenticeship)
            {
                Caption = 'Reactivate';
                ToolTip = 'Reactivate a suspended apprenticeship.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Suspended;

                trigger OnAction()
                var
                    CompletionHandler: Codeunit ApprenticeCompletionHandler;
                begin
                    CompletionHandler.ReactivateApprenticeship(Rec.RegistrationNo);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            Rec.Status::Active:
                StatusStyle := 'Favorable';
            Rec.Status::Suspended:
                StatusStyle := 'Attention';
            Rec.Status::Completed:
                StatusStyle := 'StrongAccent';
            Rec.Status::Withdrawn:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
}
