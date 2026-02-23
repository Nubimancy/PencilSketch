namespace Nubimancy.EnchantRefresh.Authentication;

page 60063 FraudReportList
{
    ApplicationArea = All;
    Caption = 'Fraud Reports';
    CardPageId = FraudReportCard;
    PageType = List;
    AboutTitle = 'Browse fraud reports';
    AboutText = 'View and manage fraud reports linked to rejected or revoked authentication requests. Track investigation progress and monitor public awareness notices issued to the enchantment community.';
    SourceTable = FraudReport;
    SourceTableView = sorting(CaseStatus, FiledDate);
    UsageCategory = Lists;

    var
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Fraud Report No."; Rec.FraudReportNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fraud report number.';
                }
                field("Auth Request No."; Rec.AuthRequestNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rejected or revoked authentication request linked to this fraud report.';
                }
                field("Fraud Type"; Rec.FraudType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category of fraud detected.';
                }
                field("Submitting Party"; Rec.SubmittingParty)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the party who submitted this fraud report.';
                }
                field("Filed Date"; Rec.FiledDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this fraud report was filed.';
                }
                field("Case Status"; Rec.CaseStatus)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the current status of this fraud case.';
                }
                field("Public Awareness Notice"; Rec.PublicAwarenessNotice)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a public awareness notice has been issued for this fraud case.';
                }
                field("Public Notice Date"; Rec.PublicNoticeDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the public awareness notice was issued.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewFraudReport)
            {
                ApplicationArea = All;
                Caption = 'New Fraud Report';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                RunObject = page FraudReportCard;
                RunPageMode = Create;
                ToolTip = 'Creates a new fraud report linked to a rejected or revoked authentication request.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.CaseStatus of
            Rec.CaseStatus::ConfirmedFraud,
            Rec.CaseStatus::PublicNoticeIssued:
                StatusStyleExpr := 'Unfavorable';
            Rec.CaseStatus::UnderInvestigation:
                StatusStyleExpr := 'Attention';
            Rec.CaseStatus::Dismissed:
                StatusStyleExpr := 'Favorable';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;
}
