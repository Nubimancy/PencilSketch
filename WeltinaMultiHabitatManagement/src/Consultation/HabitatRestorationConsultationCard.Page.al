namespace Nubimancy.MultiHabitat.Consultation;

/// <summary>
/// Card page for managing a single habitat restoration consultation. Displays the
/// consultation header, status workflow actions, and a recommendation lines subpage
/// for structured deliverable content.
/// </summary>
page 58015 "Habitat Restoration Consultation Card"
{
    Caption = 'Habitat Restoration Consultation';
    PageType = Document;
    SourceTable = "Habitat Restoration Consultation";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(ConsultationNo; Rec.ConsultationNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique consultation number.';
                }
                field(ClientNo; Rec.ClientNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the client requesting this consultation.';
                }
                field(ClientName; Rec.ClientName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the client name.';
                }
                field(EcosystemType; Rec.EcosystemType)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the ecosystem type requiring restoration.';
                }
                field(RequestDate; Rec.RequestDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the consultation was requested.';
                }
                field(AssessmentStatus; Rec.AssessmentStatus)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    StyleExpr = StatusStyle;
                    ToolTip = 'Specifies the current workflow status of this consultation.';
                }
                field(DeliveredDate; Rec.DeliveredDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    Editable = Rec.AssessmentStatus = Rec.AssessmentStatus::Delivered;
                    ToolTip = 'Specifies the date the consultation was delivered to the client.';
                }
            }
            group(LeadWarden)
            {
                Caption = 'Lead Warden';
                field(LeadWardenNo; Rec.LeadWardenNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the guild member code of the lead warden.';
                }
                field(LeadWardenName; Rec.LeadWardenName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the lead warden name.';
                }
            }
            group(SiteInfo)
            {
                Caption = 'Site';
                field(SiteAddress; Rec.SiteAddress)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies the location description of the habitat site to be assessed.';
                }
            }
            group(Internal)
            {
                Caption = 'Internal Notes';
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies internal notes about this consultation.';
                }
            }
            part(RecommendationLines; "Restoration Recommendations Subpage")
            {
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = "Consultation No." = field(ConsultationNo.);
                Caption = 'Recommendations';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(StartAssessment)
            {
                Caption = 'Start Assessment';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Start;
                ToolTip = 'Move this consultation to In Progress status, indicating the on-site assessment has begun.';
                Enabled = Rec.AssessmentStatus = Rec.AssessmentStatus::Requested;

                trigger OnAction()
                begin
                    Rec.AssessmentStatus := Rec.AssessmentStatus::InProgress;
                    Rec.Modify(true);
                end;
            }
            action(CompleteDraft)
            {
                Caption = 'Complete Draft';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = ChangeStatus;
                ToolTip = 'Mark the draft recommendations as complete and ready for client review.';
                Enabled = Rec.AssessmentStatus = Rec.AssessmentStatus::InProgress;

                trigger OnAction()
                begin
                    Rec.AssessmentStatus := Rec.AssessmentStatus::DraftComplete;
                    Rec.Modify(true);
                end;
            }
            action(SendForClientReview)
            {
                Caption = 'Send for Client Review';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = SendTo;
                ToolTip = 'Mark the consultation as sent to the client for review.';
                Enabled = Rec.AssessmentStatus = Rec.AssessmentStatus::DraftComplete;

                trigger OnAction()
                begin
                    Rec.AssessmentStatus := Rec.AssessmentStatus::ClientReview;
                    Rec.Modify(true);
                end;
            }
            action(MarkDelivered)
            {
                Caption = 'Mark as Delivered';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Completed;
                ToolTip = 'Mark the consultation as fully delivered to the client.';
                Enabled = Rec.AssessmentStatus = Rec.AssessmentStatus::ClientReview;

                trigger OnAction()
                begin
                    Rec.DeliveredDate := Today();
                    Rec.AssessmentStatus := Rec.AssessmentStatus::Delivered;
                    Rec.Modify(true);
                end;
            }
        }
    }

    var
        StatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.AssessmentStatus of
            Rec.AssessmentStatus::Requested:
                StatusStyle := 'Ambiguous';
            Rec.AssessmentStatus::InProgress:
                StatusStyle := 'Favorable';
            Rec.AssessmentStatus::DraftComplete:
                StatusStyle := 'Attention';
            Rec.AssessmentStatus::ClientReview:
                StatusStyle := 'Attention';
            Rec.AssessmentStatus::Delivered:
                StatusStyle := 'Favorable';
        end;
    end;
}
