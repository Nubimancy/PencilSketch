namespace Nubimancy.CaravanFestival.Compliance;

using Nubimancy.CaravanFestival.MarketAnalysis;

page 52010 "Cultural Compliance Monitor"
{
    ApplicationArea = All;
    Caption = 'Cultural Compliance Monitor';
    PageType = List;
    AboutTitle = 'About Cultural Compliance';
    AboutText = 'Monitor cultural compliance checks for trade documents. Track compliance status, evaluated rules, realms, cities, items, and reasons to ensure cultural trade restrictions are honored.';
    SourceTable = "Compliance Check Log";
    UsageCategory = Lists;
    Editable = false;
    SourceTableView = sorting("Entry No.") order(descending);

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                }
                field("Check Date"; Rec."Check Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the check was performed.';
                }
                field("Compliance Status"; Rec."Compliance Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the compliance check result.';
                    StyleExpr = StatusStyleTxt;
                }
                field("Rule No."; Rec."Rule No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rule that was evaluated.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item checked.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category checked.';
                }
                field(Reason; Rec.Reason)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason for the result.';
                }
                field("Checked By"; Rec."Checked By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who performed the check.';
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

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    var
        StatusStyleTxt: Text;

    local procedure SetStatusStyle()
    begin
        case Rec."Compliance Status" of
            "Compliance Status"::Compliant:
                StatusStyleTxt := 'Favorable';
            "Compliance Status"::Blocked,
            "Compliance Status"::Failed:
                StatusStyleTxt := 'Unfavorable';
            "Compliance Status"::Pending:
                StatusStyleTxt := 'Ambiguous';
            else
                StatusStyleTxt := 'Standard';
        end;
    end;
}
