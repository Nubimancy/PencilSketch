namespace Nubimancy.ArcaneScroll.Setup;

page 51099 "Scroll Preservation Setup"
{
    ApplicationArea = All;
    Caption = 'Scroll Preservation Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    AboutTitle = 'About Scroll Preservation Setup';
    AboutText = 'Configure preservation thresholds and climate tolerance settings for arcane scroll processing. Set percentage thresholds for preservation status levels, define climate lookahead periods, and configure default temperature and humidity tolerances.';
    SourceTable = "Scroll Preservation Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(PreservationThresholds)
            {
                Caption = 'Preservation Thresholds';

                field("Full Threshold %"; Rec."Full Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum preservation percentage for Full preservation status.';
                }
                field("Good Threshold %"; Rec."Good Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum preservation percentage for Good preservation status.';
                }
                field("Degraded Threshold %"; Rec."Degraded Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum preservation percentage for Degraded preservation status.';
                }
                field("Alert Threshold %"; Rec."Alert Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation percentage below which alerts are triggered.';
                }
                field("Default Degradation Rate"; Rec."Default Degradation Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default degradation rate per month when insufficient requirement data exists.';
                }
            }
            group(ClimateSettings)
            {
                Caption = 'Climate Settings';

                field("Climate Lookahead Days"; Rec."Climate Lookahead Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days in the future to check for climate-related preservation needs.';
                }
            }
            group(TemperatureTolerances)
            {
                Caption = 'Default Temperature Tolerances';

                field("Default Temperature Min"; Rec."Default Temperature Min")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default minimum temperature tolerance for scroll preservation.';
                }
                field("Default Temperature Max"; Rec."Default Temperature Max")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default maximum temperature tolerance for scroll preservation.';
                }
            }
            group(HumidityTolerances)
            {
                Caption = 'Default Humidity Tolerances';

                field("Default Humidity Min %"; Rec."Default Humidity Min %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default minimum humidity tolerance for scroll preservation.';
                }
                field("Default Humidity Max %"; Rec."Default Humidity Max %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default maximum humidity tolerance for scroll preservation.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
