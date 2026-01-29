namespace Nubimancy.Tournament.Structure;

using Nubimancy.Tournament.Arena;

page 53011 "Tournament Template Card"
{
    Caption = 'Tournament Template Card';
    PageType = Card;
    SourceTable = "Tournament Template";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the tournament template.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the tournament template.';
                }
                field("Arena Type"; Rec."Arena Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which arena type this template is designed for.';
                }
                field("Arena Profile Code"; Rec."Arena Profile Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specific arena profile.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a detailed description.';
                    MultiLine = true;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this template is active.';
                }
            }
            group("Bracket Configuration")
            {
                Caption = 'Bracket Configuration';

                field("Max Participants"; Rec."Max Participants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of participants.';
                }
                field("Bracket Format"; Rec."Bracket Format")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bracket format.';
                }
                field("Rounds Per Match"; Rec."Rounds Per Match")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of rounds per match.';
                }
                field("Match Duration (Min)"; Rec."Match Duration (Min)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard match duration in minutes.';
                }
            }
            group(Restrictions)
            {
                Caption = 'Restrictions';

                field("Weight Class Restriction"; Rec."Weight Class Restriction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies weight class restrictions.';
                }
                field("Combat Style Filter"; Rec."Combat Style Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies combat style requirements or restrictions.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season.';
                }
            }
        }
    }
}
