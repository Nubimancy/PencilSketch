namespace Nubimancy.CreatureCare.Veterinary;

using Nubimancy.CreatureCare.Species;

page 56005 "Veterinary Workspace"
{
    ApplicationArea = All;
    Caption = 'Veterinary Workspace';
    PageType = List;
    AboutTitle = 'About Veterinary Records';
    AboutText = 'Maintain veterinary examination records including diagnoses, treatment plans, medical clearances, and follow-up schedules. Supports health risk assessments and ensures creatures receive appropriate veterinary care.';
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
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                }
                field("Examination Date"; Rec."Examination Date")
                {
                    ApplicationArea = All;
                }
                field("Examination Type"; Rec."Examination Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of examination.';
                }
                field("Veterinarian"; Rec."Veterinarian")
                {
                    ApplicationArea = All;
                }
                field("Diagnosis"; Rec."Diagnosis")
                {
                    ApplicationArea = All;
                }
                field("Treatment Plan"; Rec."Treatment Plan")
                {
                    ApplicationArea = All;
                }
                field("Treatment Status"; Rec."Treatment Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the treatment.';
                }
                field("Follow-up Date"; Rec."Follow-up Date")
                {
                    ApplicationArea = All;
                }
                field("Medical Clearance Granted"; Rec."Medical Clearance Granted")
                {
                    ApplicationArea = All;
                }
                field("Health Status After"; Rec."Health Status After")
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
                    RiskAssessmentResultMsg: Label '%1';
                begin
                    RiskResult := HealthRiskAssessor.AssessIndividualRisk(Rec."Resource No.");
                    Message(RiskAssessmentResultMsg, RiskResult);
                end;
            }
        }
    }
}
