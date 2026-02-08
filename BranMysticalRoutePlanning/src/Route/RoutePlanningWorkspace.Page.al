namespace Nubimancy.MysticalRoute.Route;

using Nubimancy.Supply.Route;
using Nubimancy.Supply.Setup;
using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Design and optimize multi-leg routes with difficulty visualization.
/// Provides route planning with geographic challenge and lunar cycle warnings.
/// </summary>
page 50001 RoutePlanningWorkspace
{
    ApplicationArea = All;
    Caption = 'Route Planning Workspace';
    PageType = Document;
    AboutTitle = 'About Mystical Route Planning';
    AboutText = 'Design mystical routes with difficulty visualization, geographic challenge analysis, and lunar cycle warnings. Calculate routes, compare portal vs land options, and optimize for scroll delivery.';
    SourceTable = "Route Header";
    UsageCategory = Tasks;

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
                    ToolTip = 'Specifies the unique code for the route.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the route.';
                }
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin location for the route.';
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination location for the route.';
                }
                field("Difficulty Level"; Rec."Difficulty Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty level of the route.';
                    StyleExpr = OverallDifficultyStyle;
                }
                field("Distance (km)"; Rec."Distance (km)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total route distance in kilometers.';
                }
            }
            group(DifficultyAnalysis)
            {
                Caption = 'Difficulty Analysis';

                field(TotalDistance; TotalDistance)
                {
                    ApplicationArea = All;
                    Caption = 'Total Distance (km)';
                    ToolTip = 'Specifies the total distance across all segments.';
                    Editable = false;
                }
                field(TotalTransitTime; TotalTransitTime)
                {
                    ApplicationArea = All;
                    Caption = 'Total Transit Time (Hours)';
                    ToolTip = 'Specifies the total adjusted transit time across all segments.';
                    Editable = false;
                }
                field(TotalEstimatedCost; TotalEstimatedCost)
                {
                    ApplicationArea = All;
                    Caption = 'Total Estimated Cost';
                    ToolTip = 'Specifies the total estimated cost across all segments.';
                    Editable = false;
                }
                field(OverallDifficulty; OverallDifficultyText)
                {
                    ApplicationArea = All;
                    Caption = 'Overall Difficulty';
                    ToolTip = 'Specifies the highest difficulty level across all segments.';
                    Editable = false;
                    StyleExpr = OverallDifficultyStyle;
                }
                field(LunarWarning; LunarWarningText)
                {
                    ApplicationArea = All;
                    Caption = 'Lunar Warning';
                    ToolTip = 'Specifies any active lunar cycle warning for routes planned today.';
                    Editable = false;
                    Style = Attention;
                    Visible = HasLunarWarning;
                }
            }
            part(SegmentDetails; "Route Segment Detail List")
            {
                ApplicationArea = All;
                Caption = 'Route Segments';
                SubPageLink = "Route Code" = field(Code);
            }
        }
        area(FactBoxes)
        {
            part(RouteSegmentFactBox; "Route Segment FactBox")
            {
                ApplicationArea = All;
                Caption = 'Segment Detail';
                SubPageLink = "Route Code" = field(Code);
                Provider = SegmentDetails;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalculateRoute)
            {
                ApplicationArea = All;
                Caption = 'Calculate Route';
                ToolTip = 'Calculates difficulty scores, transit times, and costs for all segments.';
                Image = CalculateLines;

                trigger OnAction()
                var
                    Calculator: Codeunit "Advanced Route Calculator";
                begin
                    Calculator.PopulateFromRouteSegments(Rec.Code);
                    Calculator.CalculateRouteSegments(Rec.Code, Today());
                    RefreshTotals();
                    CurrPage.Update(false);
                end;
            }
            action(ComparePortalRoute)
            {
                ApplicationArea = All;
                Caption = 'Compare Portal vs. Land';
                ToolTip = 'Compares portal routing vs. traditional land route for cost and time.';
                Image = CompareCost;

                trigger OnAction()
                var
                    Calculator: Codeunit "Advanced Route Calculator";
                    PortalCost: Decimal;
                    PortalTime: Decimal;
                    LandCost: Decimal;
                    LandTime: Decimal;
                    PortalRecommended: Boolean;
                begin
                    PortalRecommended := Calculator.ComparePortalVsTraditional(
                        Rec.Code, 1000, PortalCost, PortalTime, LandCost, LandTime);

                    Message(
                        'Route Comparison:\' +
                        'Land: %1 hours, %2 cost\' +
                        'Portal: %3 hours, %4 cost\' +
                        'Recommendation: %5',
                        LandTime, LandCost, PortalTime, PortalCost,
                        SelectStr(1 + PortalRecommended.AsInteger(), 'Traditional Route,Portal Route'));
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(CalculateRoute_Promoted; CalculateRoute)
                {
                }
                actionref(ComparePortalRoute_Promoted; ComparePortalRoute)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        RefreshTotals();
    end;

    var
        TotalDistance: Decimal;
        TotalTransitTime: Decimal;
        TotalEstimatedCost: Decimal;
        OverallDifficultyText: Text;
        OverallDifficultyStyle: Text;
        LunarWarningText: Text;
        HasLunarWarning: Boolean;

    local procedure RefreshTotals()
    var
        Calculator: Codeunit "Advanced Route Calculator";
        DifficultyEngine: Codeunit "Geographic Difficulty Engine";
        OverallDiff: Enum "Route Difficulty Level";
    begin
        TotalDistance := Calculator.GetTotalDistance(Rec.Code);
        TotalTransitTime := Calculator.GetTotalTransitTime(Rec.Code);
        TotalEstimatedCost := Calculator.GetTotalEstimatedCost(Rec.Code);
        OverallDiff := Calculator.GetOverallDifficulty(Rec.Code);
        OverallDifficultyText := Format(OverallDiff);
        LunarWarningText := DifficultyEngine.GetLunarWarningMessage(Today());
        HasLunarWarning := LunarWarningText <> '';

        case OverallDiff of
            "Route Difficulty Level"::Easy:
                OverallDifficultyStyle := 'Favorable';
            "Route Difficulty Level"::Moderate:
                OverallDifficultyStyle := 'Ambiguous';
            "Route Difficulty Level"::Difficult:
                OverallDifficultyStyle := 'Attention';
            "Route Difficulty Level"::Hazardous:
                OverallDifficultyStyle := 'Unfavorable';
            else
                OverallDifficultyStyle := 'Standard';
        end;
    end;
}
