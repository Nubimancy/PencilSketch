namespace Nubimancy.TavernNetwork.CaskwardenHub;

page 63030 "Caskwarden Perf. Dashboard"
{
    ApplicationArea = All;
    Caption = 'Caskwarden Performance Dashboard';
    PageType = List;
    AboutTitle = 'About Caskwarden Performance';
    AboutText = 'Evaluate Caskwarden performance with delivery quality, inventory accuracy, satisfaction scores, on-time delivery rates, revenue vs budget, tavern growth, and quality incidents.';
    SourceTable = "Caskwarden Performance Record";
    UsageCategory = ReportsAndAnalysis;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hub location.';
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date of the period.';
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date of the period.';
                }
                field("Overall Score"; Rec."Overall Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall performance score.';
                    StyleExpr = ScoreStyle;
                }
                field(Rating; Rec.Rating)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the performance rating.';
                    StyleExpr = ScoreStyle;
                }
                field("Delivery Quality Pct."; Rec."Delivery Quality Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery quality percentage.';
                }
                field("Inventory Accuracy Pct."; Rec."Inventory Accuracy Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inventory accuracy percentage.';
                }
                field("Satisfaction Score"; Rec."Satisfaction Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average satisfaction score.';
                }
                field("On-Time Delivery Pct."; Rec."On-Time Delivery Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the on-time delivery percentage.';
                }
                field("Revenue vs. Budget Pct."; Rec."Revenue vs. Budget Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the revenue versus budget percentage.';
                }
                field("Tavern Growth Count"; Rec."Tavern Growth Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies new tavern contracts acquired.';
                }
                field("Quality Incidents"; Rec."Quality Incidents")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of quality incidents.';
                }
                field("Major Incidents"; Rec."Major Incidents")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of major incidents.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalculatePerformance)
            {
                ApplicationArea = All;
                Caption = 'Calculate Performance';
                Image = CalculateCost;
                ToolTip = 'Calculate performance scores for all Caskwardens for the current quarter.';

                trigger OnAction()
                var
                    Calculator: Codeunit "Caskwarden Perf. Calculator";
                begin
                    Calculator.CalculateAllCaskwardens(CalcDate('<-CQ>', Today()), CalcDate('<CQ>', Today()));
                    Message(CalculationCompleteMsg);
                end;
            }
        }
        area(Navigation)
        {
            action(OpenCaskwardenCard)
            {
                ApplicationArea = All;
                Caption = 'Caskwarden Profile';
                Image = Resource;
                RunObject = page "Caskwarden Profile Card";
                RunPageLink = "No." = field("Resource No.");
                ToolTip = 'Open the Caskwarden profile card.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetScoreStyle();
    end;

    var
        ScoreStyle: Text;
        CalculationCompleteMsg: Label 'Caskwarden performance calculation completed.';

    local procedure SetScoreStyle()
    begin
        case Rec.Rating of
            Rec.Rating::Exceptional:
                ScoreStyle := 'Favorable';
            Rec.Rating::Strong:
                ScoreStyle := 'Strong';
            Rec.Rating::Satisfactory:
                ScoreStyle := 'Ambiguous';
            Rec.Rating::NeedsImprovement:
                ScoreStyle := 'Unfavorable';
            else
                ScoreStyle := 'Standard';
        end;
    end;
}
