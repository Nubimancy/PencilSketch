namespace Nubimancy.CreatureCare.Veterinary;

using Nubimancy.CreatureCare.Species;

page 56005 "Veterinary Workspace"
{
    ApplicationArea = All;
    Caption = 'Veterinary Workspace';
    PageType = List;
    SourceTable = "Veterinary Record";
    UsageCategory = Tasks;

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
                field("Examination Date"; Rec."Examination Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the veterinary examination.';
                }
                field("Examination Type"; Rec."Examination Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of examination.';
                }
                field("Veterinarian"; Rec."Veterinarian")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the veterinarian who conducted the examination.';
                }
                field("Diagnosis"; Rec."Diagnosis")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the diagnosis from the examination.';
                }
                field("Treatment Plan"; Rec."Treatment Plan")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the treatment plan prescribed.';
                }
                field("Treatment Status"; Rec."Treatment Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the treatment.';
                }
                field("Follow-up Date"; Rec."Follow-up Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled follow-up date.';
                }
                field("Medical Clearance Granted"; Rec."Medical Clearance Granted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether medical clearance was granted.';
                }
                field("Health Status After"; Rec."Health Status After")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the health status after the examination.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AssessRisk)
            {
                ApplicationArea = All;
                Caption = 'Assess Health Risk';
                ToolTip = 'Runs the health risk assessment for the selected creature.';
                Image = AnalysisView;

                trigger OnAction()
                var
                    HealthRiskAssessor: Codeunit "Health Risk Assessor";
                    RiskResult: Text[250];
                begin
                    RiskResult := HealthRiskAssessor.AssessIndividualRisk(Rec."Resource No.");
                    Message(RiskResult);
                end;
            }
        }
    }
}
