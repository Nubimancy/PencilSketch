namespace Nubimancy.MultiHabitat.Education;

page 58005 "Educational Program Planner"
{
    ApplicationArea = All;
    Caption = 'Educational Program Planner';
    PageType = List;
    AboutTitle = 'About Educational Programs';
    AboutText = 'Plan and schedule educational sessions with institutional partners, managing participant numbers, habitat assignments, instructor scheduling, and creature availability. Validates creature wellness before educational interactions.';
    SourceTable = "Educational Session";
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
                field("Program Code"; Rec."Program Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the program template.';
                }
                field("Partnership Code"; Rec."Partnership Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institutional partnership.';
                }
                field("Session Date"; Rec."Session Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the session date.';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start time.';
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end time.';
                }
                field("No. of Participants"; Rec."No. of Participants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of participants.';
                }
                field("Habitat Code"; Rec."Habitat Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the habitat for this session.';
                }
                field("Instructor Name"; Rec."Instructor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the instructor.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the session status.';
                }
                field("Creatures Available"; Rec."Creatures Available")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether creatures are available.';
                }
                field("Impact Score"; Rec."Impact Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the educational impact score.';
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
            action(CheckAvailability)
            {
                ApplicationArea = All;
                Caption = 'Check Creature Availability';
                Image = CheckList;
                ToolTip = 'Checks creature availability for this session based on health, stress, and breeding status.';

                trigger OnAction()
                var
                    EducAvailEngine: Codeunit "Educ. Availability Engine";
                begin
                    EducAvailEngine.UpdateSessionAvailability(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
