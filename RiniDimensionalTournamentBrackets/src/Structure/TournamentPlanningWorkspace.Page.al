namespace Nubimancy.Tournament.Structure;

using Nubimancy.Tournament.Arena;

page 53010 "Tournament Planning Workspace"
{
    Caption = 'Tournament Planning Workspace';
    PageType = List;
    AboutTitle = 'Browse Tournament Templates';
    AboutText = 'View and manage tournament templates including bracket formats, arena assignments, and seasonal configurations for cross-realm competitions.';
    SourceTable = "Tournament Template";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Tournament Template Card";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Arena Type"; Rec."Arena Type")
                {
                    ApplicationArea = All;
                }
                field("Bracket Format"; Rec."Bracket Format")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bracket format.';
                }
                field("Max Participants"; Rec."Max Participants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of participants.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this template is active.';
                }
            }
        }
    }
}
