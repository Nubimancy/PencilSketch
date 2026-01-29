namespace Nubimancy.Supply.Route;

/// <summary>
/// List page for managing route difficulty levels.
/// </summary>
page 81001 RouteDifficulty
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = RouteDifficulty;
    Caption = 'Route Difficulty';
    CardPageId = RouteDifficultyCard;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this route difficulty level.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the route difficulty level.';
                }
                field("Difficulty Level"; Rec."Difficulty Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty level category (Green, Yellow, Orange, Red).';
                }
                field("Cost Multiplier"; Rec."Cost Multiplier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost multiplier for routes with this difficulty (Green=1.0, Yellow=1.3, Orange=1.6, Red=2.0).';
                }
                field("Speed Factor"; Rec."Speed Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the speed factor for routes with this difficulty (1.0 = normal speed, <1.0 = slower).';
                }
                field("Safety Rating"; Rec."Safety Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the safety rating for this route difficulty (1-10 scale, 10 being safest).';
                }
            }
        }
    }
}
