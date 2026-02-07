namespace Nubimancy.MysticalRoute.Route;

using Nubimancy.Supply.Setup;

/// <summary>
/// List page for Route Segment Details within a route.
/// </summary>
page 50005 "Route Segment Detail List"
{
    ApplicationArea = All;
    Caption = 'Route Segment Details';
    PageType = ListPart;
    SourceTable = "Route Segment Detail";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Segment No."; Rec."Segment No.")
                {
                    ApplicationArea = All;
                }
                field("From Location Code"; Rec."From Location Code")
                {
                    ApplicationArea = All;
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    ApplicationArea = All;
                }
                field("Distance (km)"; Rec."Distance (km)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the distance of this segment in kilometers.';
                }
                field("Transport Mode"; Rec."Transport Mode")
                {
                    ApplicationArea = All;
                }
                field("Challenge Type"; Rec."Challenge Type")
                {
                    ApplicationArea = All;
                }
                field("Difficulty Score"; Rec."Difficulty Score")
                {
                    ApplicationArea = All;
                    StyleExpr = DifficultyStyle;
                }
                field("Difficulty Level"; Rec."Difficulty Level")
                {
                    ApplicationArea = All;
                    StyleExpr = DifficultyStyle;
                }
                field("Lunar Adjusted Difficulty"; Rec."Lunar Adjusted Difficulty")
                {
                    ApplicationArea = All;
                    StyleExpr = LunarDifficultyStyle;
                }
                field("Adjusted Transit Time (Hours)"; Rec."Adjusted Transit Time (Hours)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transit time adjusted for difficulty.';
                }
                field("Estimated Cost"; Rec."Estimated Cost")
                {
                    ApplicationArea = All;
                }
                field("Customs Required"; Rec."Customs Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether customs clearance is required.';
                }
                field("Lunar Warning"; Rec."Lunar Warning")
                {
                    ApplicationArea = All;
                    Style = Attention;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetDifficultyStyles();
    end;

    var
        DifficultyStyle: Text;
        LunarDifficultyStyle: Text;

    local procedure SetDifficultyStyles()
    begin
        case Rec."Difficulty Level" of
            "Route Difficulty Level"::Green:
                DifficultyStyle := 'Favorable';
            "Route Difficulty Level"::Yellow:
                DifficultyStyle := 'Ambiguous';
            "Route Difficulty Level"::Orange:
                DifficultyStyle := 'Attention';
            "Route Difficulty Level"::Red:
                DifficultyStyle := 'Unfavorable';
            else
                DifficultyStyle := 'Standard';
        end;

        case Rec."Lunar Adjusted Difficulty" of
            "Route Difficulty Level"::Green:
                LunarDifficultyStyle := 'Favorable';
            "Route Difficulty Level"::Yellow:
                LunarDifficultyStyle := 'Ambiguous';
            "Route Difficulty Level"::Orange:
                LunarDifficultyStyle := 'Attention';
            "Route Difficulty Level"::Red:
                LunarDifficultyStyle := 'Unfavorable';
            else
                LunarDifficultyStyle := 'Standard';
        end;
    end;
}
