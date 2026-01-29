namespace Nubimancy.Supply.Route;

/// <summary>
/// Card page for detailed route difficulty management.
/// </summary>
page 81002 RouteDifficultyCard
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = RouteDifficulty;
    Caption = 'Route Difficulty Card';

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
            }
            group(Impact)
            {
                Caption = 'Impact Factors';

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
