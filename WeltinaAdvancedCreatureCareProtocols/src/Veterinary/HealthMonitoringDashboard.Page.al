namespace Nubimancy.CreatureCare.Veterinary;

using Nubimancy.CreatureCare.Tracking;
using Nubimancy.CreatureCare.Species;

page 56006 "Health Monitoring Dashboard"
{
    ApplicationArea = All;
    Caption = 'Health Monitoring Dashboard';
    PageType = List;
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
                    ToolTip = 'Specifies the resource number of the creature.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species of the creature.';
                }
                field("Observation Date"; Rec."Observation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the health observation.';
                }
                field("Health Status"; Rec."Health Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the health status observed.';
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
                    ToolTip = 'Specifies whether an injury was reported.';
                }
                field("Lunar Phase"; Rec."Lunar Phase")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lunar phase at the time of observation.';
                }
                field("Observer"; Rec."Observer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the person who recorded this observation.';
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
                begin
                    if Rec."Species Code" <> '' then
                        HealthRiskAssessor.AssessHealthRisks(Rec."Species Code")
                    else
                        Error('Please select a record with a species code to assess.');
                end;
            }
        }
    }
}
