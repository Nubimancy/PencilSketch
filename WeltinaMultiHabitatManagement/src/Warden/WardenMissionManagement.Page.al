namespace Nubimancy.MultiHabitat.Warden;

page 58008 "Warden Mission Management"
{
    ApplicationArea = All;
    Caption = 'Warden Mission Management';
    PageType = List;
    AboutTitle = 'About Warden Missions';
    AboutText = 'Coordinate warden missions for resource collection and territory management. Track mission status, assigned wardens, collection targets, compliance validation, and ethical compliance scores to ensure sustainable practices.';
    SourceTable = "Warden Mission";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Mission No."; Rec."Mission No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mission number.';
                }
                field("Mission Name"; Rec."Mission Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mission name.';
                }
                field("Territory Code"; Rec."Territory Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the territory.';
                }
                field("Mission Type"; Rec."Mission Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mission type.';
                }
                field("Mission Status"; Rec."Mission Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mission status.';
                }
                field("Assigned Warden Code"; Rec."Assigned Warden Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned Warden.';
                }
                field("Assigned Warden Name"; Rec."Assigned Warden Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Warden name.';
                }
                field("Planned Start Date"; Rec."Planned Start Date")
                {
                    ApplicationArea = All;
                }
                field("Planned End Date"; Rec."Planned End Date")
                {
                    ApplicationArea = All;
                }
                field("Mission Status2"; Rec."Mission Status")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ToolTip = 'Specifies the mission status.';
                }
                field("Collection Target"; Rec."Collection Target")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the collection target.';
                }
                field("Planned Quantity"; Rec."Planned Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the planned quantity.';
                }
                field("Compliance Validated"; Rec."Compliance Validated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies compliance validation status.';
                }
                field("Ethical Compliance Score"; Rec."Ethical Compliance Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ethical compliance score.';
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
            action(SuggestWarden)
            {
                ApplicationArea = All;
                Caption = 'Suggest Warden';
                Image = Suggest;
                ToolTip = 'Suggests the best Warden for this mission based on expertise and availability.';

                trigger OnAction()
                var
                    DeploymentOptimizer: Codeunit "Warden Deployment Optimizer";
                    SuggestedWarden: Code[20];
                    RecommendedWardenMsg: Label 'Recommended Warden: %1', Comment = '%1 = Warden Code';
                    NoSuitableWardenMsg: Label 'No suitable Warden found for this mission.';
                begin
                    SuggestedWarden := DeploymentOptimizer.SuggestAssignment(Rec."Mission No.");
                    if SuggestedWarden <> '' then
                        Message(RecommendedWardenMsg, SuggestedWarden)
                    else
                        Message(NoSuitableWardenMsg);
                end;
            }
            action(ValidateCompliance)
            {
                ApplicationArea = All;
                Caption = 'Validate Compliance';
                Image = Approve;
                ToolTip = 'Validates this mission against sustainability quotas and ethics standards.';

                trigger OnAction()
                var
                    ComplianceChecker: Codeunit "Mission Compliance Checker";
                    ComplianceValidatedMsg: Label 'Mission compliance validated successfully.';
                    ComplianceFailedMsg: Label 'Mission compliance check failed. See compliance notes for details.';
                begin
                    if ComplianceChecker.ValidateMissionCompliance(Rec."Mission No.") then
                        Message(ComplianceValidatedMsg)
                    else
                        Message(ComplianceFailedMsg);
                    CurrPage.Update(false);
                end;
            }
            action(CreatePerformanceRecord)
            {
                ApplicationArea = All;
                Caption = 'Create Performance Record';
                Image = PostDocument;
                ToolTip = 'Creates a performance record from this completed mission.';

                trigger OnAction()
                var
                    ComplianceChecker: Codeunit "Mission Compliance Checker";
                    PerformanceRecordCreatedMsg: Label 'Performance record created.';
                begin
                    ComplianceChecker.CreatePerformanceRecord(Rec."Mission No.");
                    Message(PerformanceRecordCreatedMsg);
                end;
            }
        }
    }
}
