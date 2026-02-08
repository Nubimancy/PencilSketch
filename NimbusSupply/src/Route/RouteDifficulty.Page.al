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
    AboutTitle = 'About Route Difficulty';
    AboutText = 'View and manage route difficulty levels. Use filters to find difficulty levels and configure cost multipliers, speed factors, and safety ratings that affect route planning.';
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
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Difficulty Level"; Rec."Difficulty Level")
                {
                    ApplicationArea = All;
                }
                field("Cost Multiplier"; Rec."Cost Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Speed Factor"; Rec."Speed Factor")
                {
                    ApplicationArea = All;
                }
                field("Safety Rating"; Rec."Safety Rating")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
