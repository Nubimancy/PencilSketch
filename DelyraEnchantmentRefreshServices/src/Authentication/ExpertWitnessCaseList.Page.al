namespace Nubimancy.EnchantRefresh.Authentication;

page 60067 ExpertWitnessCaseList
{
    ApplicationArea = All;
    Caption = 'Expert Witness Cases';
    CardPageId = ExpertWitnessCaseCard;
    PageType = List;
    AboutTitle = 'Browse expert witness cases';
    AboutText = 'View and manage all expert witness engagements. Track testimony preparation progress, monitor outstanding fee billing, and find cases requiring action.';
    SourceTable = ExpertWitnessCase;
    SourceTableView = sorting(TestimonyStatus, CaseDate);
    UsageCategory = Lists;

    var
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Case No."; Rec.CaseNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expert witness case number.';
                }
                field("Dispute Reference"; Rec.DisputeReference)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the external dispute reference number.';
                }
                field("Requesting Party"; Rec.RequestingParty)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the party requesting expert testimony.';
                }
                field("Case Date"; Rec.CaseDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the case was opened.';
                }
                field("Testimony Status"; Rec.TestimonyStatus)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the current testimony preparation and delivery status.';
                }
                field("Agreed Fee"; Rec.AgreedFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the agreed expert witness fee.';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the fee has been invoiced.';
                }
                field("Closed Date"; Rec.ClosedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the case was closed.';
                }
            }
        }
        area(FactBoxes)
        {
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
            action(NewCase)
            {
                ApplicationArea = All;
                Caption = 'New Case';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                RunObject = page ExpertWitnessCaseCard;
                RunPageMode = Create;
                ToolTip = 'Creates a new expert witness case.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.TestimonyStatus of
            Rec.TestimonyStatus::CaseClosed:
                StatusStyleExpr := 'Favorable';
            Rec.TestimonyStatus::TestimonyGiven,
            Rec.TestimonyStatus::StatementSubmitted:
                StatusStyleExpr := 'Attention';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;
}
