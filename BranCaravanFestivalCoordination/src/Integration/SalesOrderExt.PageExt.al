namespace Nubimancy.CaravanFestival.Integration;

using Microsoft.Sales.Document;
using Nubimancy.CaravanFestival.MarketAnalysis;
using Nubimancy.CaravanFestival.Compliance;

pageextension 52040 "Sales Order Festival Ext" extends "Sales Order"
{
    layout
    {
        addafter(General)
        {
            group("Cultural Compliance")
            {
                Caption = 'Cultural Compliance';

                field("Cultural Compliance Status"; Rec."Cultural Compliance Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural compliance validation status.';
                    Editable = false;
                    StyleExpr = ComplianceStyleTxt;
                }
                field("Compliance Check Date"; Rec."Compliance Check Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the last compliance check was performed.';
                    Editable = false;
                }
                field("Compliance Rule No."; Rec."Compliance Rule No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the applicable compliance rule.';
                    Editable = false;
                }
            }
            group("Market Analysis")
            {
                Caption = 'Market Analysis';

                field("Route Code"; Rec."Route Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route for profitability analysis.';
                }
                field("Profitability Pct"; Rec."Profitability Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the calculated profitability percentage.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action(ValidateCompliance)
            {
                ApplicationArea = All;
                Caption = 'Validate Cultural Compliance';
                ToolTip = 'Validates this order against cultural compliance rules.';
                Image = CheckRulesSyntax;

                trigger OnAction()
                var
                    RuleValidator: Codeunit "Cultural Rule Validator";
                begin
                    RuleValidator.ValidateSalesOrder(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
        addlast(Promoted)
        {
            actionref(ValidateCompliance_Promoted; ValidateCompliance)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetComplianceStyle();
    end;

    var
        ComplianceStyleTxt: Text;

    local procedure SetComplianceStyle()
    begin
        case Rec."Cultural Compliance Status" of
            "Compliance Status"::Compliant:
                ComplianceStyleTxt := 'Favorable';
            "Compliance Status"::Failed,
            "Compliance Status"::Blocked:
                ComplianceStyleTxt := 'Unfavorable';
            "Compliance Status"::Pending:
                ComplianceStyleTxt := 'Ambiguous';
            else
                ComplianceStyleTxt := 'Standard';
        end;
    end;
}
