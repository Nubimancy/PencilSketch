namespace Nubimancy.MysticalRoute.Route;

/// <summary>
/// FactBox showing detailed geographic challenge information for a route segment.
/// </summary>
page 50006 "Route Segment FactBox"
{
    ApplicationArea = All;
    Caption = 'Segment Challenge Detail';
    PageType = CardPart;
    SourceTable = "Route Segment Detail";

    layout
    {
        area(Content)
        {
            field("Challenge Type"; Rec."Challenge Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the geographic challenge type for this segment.';
            }
            field("Elevation Gain (m)"; Rec."Elevation Gain (m)")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the elevation gain in meters.';
            }
            field("Has Magical Barrier"; Rec."Has Magical Barrier")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether this segment has magical barriers.';
            }
            field("Difficulty Score"; Rec."Difficulty Score")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the calculated difficulty score.';
            }
            field("Difficulty Level"; Rec."Difficulty Level")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the difficulty level.';
            }
            field("Cost Multiplier"; Rec."Cost Multiplier")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the cost multiplier.';
            }
            field("Customs Required"; Rec."Customs Required")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether customs clearance is required.';
            }
            field("Customs Delay (Days)"; Rec."Customs Delay (Days)")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the customs delay in days.';
            }
            field("Lunar Warning"; Rec."Lunar Warning")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies lunar cycle warnings.';
                Style = Attention;
            }
        }
    }
}
