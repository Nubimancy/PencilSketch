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
    AboutTitle = 'About Route Difficulty';
    AboutText = 'View and edit detailed information for a route difficulty level. Configure difficulty settings and impact factors including cost multipliers, speed factors, and safety ratings.';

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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Difficulty Level"; Rec."Difficulty Level")
                {
                    ApplicationArea = All;
                }
            }
            group(Impact)
            {
                Caption = 'Impact Factors';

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
