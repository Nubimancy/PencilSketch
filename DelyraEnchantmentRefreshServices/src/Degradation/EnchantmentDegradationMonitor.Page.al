namespace Nubimancy.EnchantRefresh.Degradation;

using Nubimancy.EnchantRefresh.CoreModel;

page 60020 "Enchantment Degradation Monitor"
{
    ApplicationArea = All;
    Caption = 'Enchantment Degradation Monitor';
    Editable = false;
    PageType = List;
    AboutTitle = 'Monitor enchantment degradation';
    AboutText = 'Track enchantment effectiveness degradation over time. Monitor effectiveness percentages, degradation levels, predicted days remaining, and recommended refresh methods to maintain optimal enchantment performance.';
    SourceTable = "Degradation Measurement";
    SourceTableView = sorting("Enchantment Type Code", "Measurement Date") order(descending);
    UsageCategory = Lists;

    var
        DegradationPredictionCompletedMsg: Label 'Degradation prediction completed.';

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
                field("Service Item No."; Rec."Service Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the service item.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field("Enchantment Type Code"; Rec."Enchantment Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
                }
                field("Measurement Date"; Rec."Measurement Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measurement date.';
                }
                field("Effectiveness Pct"; Rec."Effectiveness Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measured effectiveness.';
                    Style = Attention;
                    StyleExpr = Rec."Effectiveness Pct" < 50;
                }
                field("Degradation Level"; Rec."Degradation Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation level.';
                }
                field("Days Since Enchantment"; Rec."Days Since Enchantment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies days since enchantment.';
                }
                field("Predicted Days Remaining"; Rec."Predicted Days Remaining")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies predicted days to critical.';
                    Style = Unfavorable;
                    StyleExpr = Rec."Predicted Days Remaining" < 30;
                }
                field("Recommended Method"; Rec."Recommended Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recommended refresh method.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes.';
                }
                field("Measured By"; Rec."Measured By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who took the measurement.';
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
            action(PredictDegradation)
            {
                ApplicationArea = All;
                Caption = 'Run Degradation Prediction';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Runs the degradation predictor for all tracked enchantments.';

                trigger OnAction()
                var
                    Predictor: Codeunit "Degradation Predictor";
                    ServiceItem: Record "Service Item";
                    DaysSince: Integer;
                    Effectiveness: Decimal;
                begin
                    ServiceItem.SetFilter("Enchantment Type Code", '<>%1', '');
                    if ServiceItem.FindSet() then
                        repeat
                            if ServiceItem."Enchantment Date" <> 0D then begin
                                DaysSince := Today() - ServiceItem."Enchantment Date";
                                Effectiveness := Predictor.CalculateEffectiveness(ServiceItem."Enchantment Type Code", DaysSince);
                                Predictor.CreateMeasurement(
                                    ServiceItem."No.", ServiceItem."Item No.",
                                    ServiceItem."Enchantment Type Code",
                                    Effectiveness, DaysSince);
                            end;
                        until ServiceItem.Next() = 0;
                    Message(DegradationPredictionCompletedMsg);
                end;
            }
        }
    }
}
