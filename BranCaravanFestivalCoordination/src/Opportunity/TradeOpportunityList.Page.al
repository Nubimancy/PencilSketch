namespace Nubimancy.CaravanFestival.Opportunity;

using Nubimancy.CaravanFestival.MarketAnalysis;

page 52030 "Trade Opportunity List"
{
    ApplicationArea = All;
    Caption = 'Trade Opportunities';
    PageType = List;
    AboutTitle = 'About Trade Opportunities';
    AboutText = 'Identify and track trade opportunities between cities with price differentials, estimated profits, source and target markets, and opportunity status for festival caravan optimization.';
    SourceTable = "Trade Opportunity";
    UsageCategory = Lists;
    CardPageId = "Trade Opportunity Card";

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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opportunity description.';
                }
                field("Opportunity Type"; Rec."Opportunity Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opportunity type.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status.';
                    StyleExpr = StatusStyleTxt;
                }
                field("Source City Code"; Rec."Source City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source city.';
                }
                field("Target City Code"; Rec."Target City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target city.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category.';
                }
                field("Price Differential Pct"; Rec."Price Differential Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the price differential.';
                }
                field("Estimated Profit"; Rec."Estimated Profit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies estimated profit.';
                }
                field("Identified Date"; Rec."Identified Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when identified.';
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
            action(RunDetection)
            {
                ApplicationArea = All;
                Caption = 'Run Detection';
                ToolTip = 'Runs the full opportunity detection engine.';
                Image = AnalysisView;

                trigger OnAction()
                var
                    DetectionEngine: Codeunit "Opportunity Detection Engine";
                begin
                    DetectionEngine.RunFullDetection();
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(RunDetection_Promoted; RunDetection)
            {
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
        case Rec.Status of
            "Opportunity Status"::Identified:
                StatusStyleTxt := 'Attention';
            "Opportunity Status"::Evaluating:
                StatusStyleTxt := 'Ambiguous';
            "Opportunity Status"::"In Progress":
                StatusStyleTxt := 'Favorable';
            "Opportunity Status"::Completed:
                StatusStyleTxt := 'Favorable';
            "Opportunity Status"::Abandoned:
                StatusStyleTxt := 'Unfavorable';
            else
                StatusStyleTxt := 'Standard';
        end;
    end;
}
