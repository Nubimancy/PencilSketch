namespace Nubimancy.FighterProgression.CareerTransition;

page 54007 "Guard Placement Board"
{
    ApplicationArea = All;
    Caption = 'Guard Placement Board';
    PageType = List;
    AboutTitle = 'Match Fighters to Post-Career Opportunities';
    AboutText = 'Browse available guard, trainer, and escort positions for career-transitioning fighters. Match fighter skills to opportunity requirements including route difficulty and climate adaptation.';
    SourceTable = "Placement Opportunity";
    UsageCategory = Lists;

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
                field("Opportunity Code"; Rec."Opportunity Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opportunity code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opportunity description.';
                }
                field("Role Type"; Rec."Role Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the role type.';
                }
                field("Employer Name"; Rec."Employer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employer name.';
                }
                field(Location; Rec.Location)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location.';
                }
                field("Route Difficulty"; Rec."Route Difficulty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route difficulty.';
                }
                field(Climate; Rec.Climate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate.';
                }
                field("Contract Duration"; Rec."Contract Duration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract duration.';
                }
                field("Compensation Per Month"; Rec."Compensation Per Month")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the monthly compensation.';
                }
                field("Is Open"; Rec."Is Open")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the opportunity is open.';
                }
                field("Assigned Fighter No."; Rec."Assigned Fighter No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned fighter.';
                }
                field("Assignment Date"; Rec."Assignment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assignment date.';
                }
                field("Required Skill: Endurance"; Rec."Required Skill: Endurance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the required endurance level.';
                }
                field("Required Skill: Perception"; Rec."Required Skill: Perception")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the required perception level.';
                }
                field("Required Skill: Combat"; Rec."Required Skill: Combat")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the required combat level.';
                }
                field("Required Skill: Leadership"; Rec."Required Skill: Leadership")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the required leadership level.';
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
            action(FindCandidates)
            {
                ApplicationArea = All;
                Caption = 'Find Candidates';
                Image = Find;
                ToolTip = 'Find fighter candidates matching this placement opportunity.';

                trigger OnAction()
                var
                    RunMatchingEngineMsg: Label 'Run Placement Matching Engine to find candidates for this opportunity.';
                begin
                    Message(RunMatchingEngineMsg);
                end;
            }
        }
        area(Promoted)
        {
            actionref(FindCandidatesRef; FindCandidates) { }
        }
    }
}
