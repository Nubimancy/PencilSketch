namespace Nubimancy.CreatureCare.Veterinary;

using Nubimancy.CreatureCare.Tracking;
using Nubimancy.CreatureCare.Species;

page 56006 "Health Monitoring Dashboard"
{
    ApplicationArea = All;
    Caption = 'Health Monitoring Dashboard';
    PageType = List;
    AboutTitle = 'About Health Monitoring';
    AboutText = 'Track creature health observations including status, conditions, injuries, and lunar phase correlations. Use this dashboard to identify health trends, run population assessments, and monitor chronic conditions across species.';
    SourceTable = "Creature Health Log";
    UsageCategory = ReportsAndAnalysis;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                }
                field("Observation Date"; Rec."Observation Date")
                {
                    ApplicationArea = All;
                }
                field("Health Status"; Rec."Health Status")
                {
                    ApplicationArea = All;
                }
                field("Condition Observed"; Rec."Condition Observed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any specific condition observed.';
                }
                field("Is Chronic"; Rec."Is Chronic")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the condition is chronic.';
                }
                field("Injury Reported"; Rec."Injury Reported")
                {
                    ApplicationArea = All;
                }
                field("Lunar Phase"; Rec."Lunar Phase")
                {
                    ApplicationArea = All;
                }
                field("Observer"; Rec."Observer")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RunPopulationAssessment)
            {
                ApplicationArea = All;
                Caption = 'Run Population Assessment';
                ToolTip = 'Runs health risk assessment across the species population.';
                Image = Statistics;

                trigger OnAction()
                var
                    HealthRiskAssessor: Codeunit "Health Risk Assessor";
                    ErrInfo: ErrorInfo;
                    MissingSpeciesCodeErr: Label 'Please select a record with a species code to assess.';
                    SelectRecordLbl: Label 'Select Record';
                begin
                    if Rec."Species Code" <> '' then
                        HealthRiskAssessor.AssessHealthRisks(Rec."Species Code")
                    else begin
                        ErrInfo.Title := 'Species Code Required';
                        ErrInfo.Message := MissingSpeciesCodeErr;
                        ErrInfo.DetailedMessage := 'Population health assessment requires a species code. Select a health log record with a valid species code to run the assessment.';
                        ErrInfo.PageNo := Page::"Health Monitoring Dashboard";
                        Error(ErrInfo);
                    end;
                end;
            }
        }
    }
}
