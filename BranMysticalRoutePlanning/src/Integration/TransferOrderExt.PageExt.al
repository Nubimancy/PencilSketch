namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.MysticalRoute.Geographic;
using Nubimancy.MysticalRoute.Route;
using Nubimancy.MysticalRoute.Tracking;

/// <summary>
/// Extends the Transfer Order page with Route Planning FastTab.
/// Shows route segments, difficulty visualization, portal comparison, and lunar warnings.
/// </summary>
pageextension 50000 TransferOrderExt extends "Transfer Order"
{
    layout
    {
        addafter(General)
        {
            group(RoutePlanning)
            {
                Caption = 'Route Planning';

                field("Portal Routing"; Rec."Portal Routing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this transfer uses portal routing.';
                }
                field("Portal Reservation No."; Rec."Portal Reservation No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal reservation number.';
                }
                field("Route Difficulty Score"; Rec."Route Difficulty Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the calculated difficulty score.';
                    StyleExpr = DifficultyStyle;
                }
                field("Lunar Adjusted Difficulty"; Rec."Lunar Adjusted Difficulty")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lunar-adjusted difficulty level.';
                    StyleExpr = LunarDifficultyStyle;
                }
                field("Lunar Warning"; Rec."Lunar Warning")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any lunar cycle warning.';
                    Style = Attention;
                    Visible = HasLunarWarning;
                }
            }
            group(TrackingInfo)
            {
                Caption = 'Tracking';

                field("Tracking Reference"; Rec."Tracking Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the public tracking reference.';
                }
                field("Last Tracking Event"; Rec."Last Tracking Event")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the most recent tracking event.';
                }
                field("Last Tracking DateTime"; Rec."Last Tracking DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date/time of the last tracking event.';
                }
                field("Current Location Code"; Rec."Current Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location of the shipment.';
                }
                field("Est. Arrival DateTime"; Rec."Est. Arrival DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated arrival date/time.';
                }
            }
        }
    }

    actions
    {
        addlast(processing)
        {
            action(CalculateRouteDifficulty)
            {
                ApplicationArea = All;
                Caption = 'Calculate Route Difficulty';
                ToolTip = 'Calculates the difficulty score for the assigned route.';
                Image = CalculateLines;

                trigger OnAction()
                var
                    Calculator: Codeunit "Advanced Route Calculator";
                    DifficultyEngine: Codeunit "Geographic Difficulty Engine";
                    ErrorInfo: ErrorInfo;
                    RouteCodeRequiredErr: Label 'A route code must be assigned before calculating difficulty.';
                begin
                    if Rec."Route Code" = '' then begin
                        ErrorInfo.Title := RouteCodeRequiredErr;
                        ErrorInfo.Message := 'Please assign a route code to this transfer order before calculating difficulty.';
                        ErrorInfo.AddAction('View Routes', Codeunit::"Advanced Route Calculator", 'OpenRouteList');
                        Error(ErrorInfo);
                    end;

                    Calculator.PopulateFromRouteSegments(Rec."Route Code");
                    Calculator.CalculateRouteSegments(Rec."Route Code", Today());

                    Rec."Lunar Warning" := CopyStr(DifficultyEngine.GetLunarWarningMessage(Today()), 1, 250);
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(ViewTrackingEvents)
            {
                ApplicationArea = All;
                Caption = 'Tracking Events';
                ToolTip = 'View all tracking events for this transfer order.';
                Image = Track;
                RunObject = page "Tracking Event Timeline";
                RunPageLink = "Transfer Order No." = field("No.");
            }
            action(ComparePortalVsLand)
            {
                ApplicationArea = All;
                Caption = 'Portal vs. Land Comparison';
                ToolTip = 'Compares portal routing with traditional land route.';
                Image = CompareCost;

                trigger OnAction()
                var
                    Calculator: Codeunit "Advanced Route Calculator";
                    PortalCost: Decimal;
                    PortalTime: Decimal;
                    LandCost: Decimal;
                    LandTime: Decimal;
                    PortalRecommended: Boolean;
                    ErrorInfo: ErrorInfo;
                    RouteCodeRequiredErr: Label 'A route code must be assigned before comparing routes.';
                    RouteComparisonMsg: Label 'Route Comparison:\Land Route: %1 hours, %2 cost\Portal Route: %3 hours, %4 cost\Recommendation: %5', Comment = '%1 = Land Time, %2 = Land Cost, %3 = Portal Time, %4 = Portal Cost, %5 = Recommendation';
                begin
                    if Rec."Route Code" = '' then begin
                        ErrorInfo.Title := RouteCodeRequiredErr;
                        ErrorInfo.Message := 'Please assign a route code to this transfer order before comparing routes.';
                        ErrorInfo.AddAction('View Routes', Codeunit::"Advanced Route Calculator", 'OpenRouteList');
                        Error(ErrorInfo);
                    end;

                    PortalRecommended := Calculator.ComparePortalVsTraditional(
                        Rec."Route Code", 1000, PortalCost, PortalTime, LandCost, LandTime);

                    Message(RouteComparisonMsg,
                        LandTime, LandCost, PortalTime, PortalCost,
                        SelectStr(1 + PortalRecommended.AsInteger(), 'Traditional Route,Portal Route'));
                end;
            }
        }
        addlast(Promoted)
        {
            group(Category_MysticalRoute)
            {
                Caption = 'Route Planning';

                actionref(CalculateRouteDifficulty_Promoted; CalculateRouteDifficulty)
                {
                }
                actionref(ViewTrackingEvents_Promoted; ViewTrackingEvents)
                {
                }
                actionref(ComparePortalVsLand_Promoted; ComparePortalVsLand)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyles();
    end;

    var
        DifficultyStyle: Text;
        LunarDifficultyStyle: Text;
        HasLunarWarning: Boolean;

    local procedure SetStyles()
    begin
        HasLunarWarning := Rec."Lunar Warning" <> '';

        case Rec."Lunar Adjusted Difficulty" of
            "Route Difficulty Level"::Easy:
                begin
                    DifficultyStyle := 'Favorable';
                    LunarDifficultyStyle := 'Favorable';
                end;
            "Route Difficulty Level"::Moderate:
                begin
                    DifficultyStyle := 'Ambiguous';
                    LunarDifficultyStyle := 'Ambiguous';
                end;
            "Route Difficulty Level"::Difficult:
                begin
                    DifficultyStyle := 'Attention';
                    LunarDifficultyStyle := 'Attention';
                end;
            "Route Difficulty Level"::Hazardous:
                begin
                    DifficultyStyle := 'Unfavorable';
                    LunarDifficultyStyle := 'Unfavorable';
                end;
            else begin
                DifficultyStyle := 'Standard';
                LunarDifficultyStyle := 'Standard';
            end;
        end;
    end;
}
