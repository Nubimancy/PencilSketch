namespace Nubimancy.Tournament.Arena;

page 53000 "Arena Profile Card"
{
    Caption = 'Arena Profile Card';
    PageType = Card;
    AboutTitle = 'Configure Arena Environmental Profiles';
    AboutText = 'Set up arena profiles with environmental risk factors, safety thresholds, capacity limits, difficulty weightings, and cultural combat rules for multi-realm tournaments.';
    SourceTable = "Arena Profile";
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
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Arena Type"; Rec."Arena Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of arena environment.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a detailed description of the arena.';
                    MultiLine = true;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the arena is currently active.';
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';

                field(SpectatorCapacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum spectator capacity.';
                }
                field("Fighter Capacity"; Rec."Fighter Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of fighters.';
                }
            }
            group("Environmental Risk")
            {
                Caption = 'Environmental Risk';

                field("Difficulty Weighting"; Rec."Difficulty Weighting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the point multiplier for this arena.';
                }
                field("Environmental Risk %"; Rec."Environmental Risk %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the baseline environmental risk percentage.';
                }
                field("Safety Threshold %"; Rec."Safety Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum severity percentage before match delay.';
                }
            }
            group("Cultural Rules")
            {
                Caption = 'Cultural Rules';

                field("Cultural Combat Rules"; Rec."Cultural Combat Rules")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies cultural combat rules for this arena.';
                    MultiLine = true;
                }
                field("Restricted Techniques"; Rec."Restricted Techniques")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies restricted techniques at this arena.';
                    MultiLine = true;
                }
                field("Required Rituals"; Rec."Required Rituals")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies rituals required before matches.';
                    MultiLine = true;
                }
            }
        }
    }
}
