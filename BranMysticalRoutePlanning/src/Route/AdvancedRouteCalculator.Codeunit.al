namespace Nubimancy.MysticalRoute.Route;

using Nubimancy.MysticalRoute.Geographic;
using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.CoreFoundation.Lunar;
using Nubimancy.Supply.Setup;
using Nubimancy.Supply.Route;
using Nubimancy.Supply.Logistics;
using Bran.RoutePlanning;

/// <summary>
/// Calculates optimal routes with geographic challenges and portal options.
/// Integrates geographic difficulty scoring and lunar cycle danger adjustments.
/// </summary>
codeunit 50001 AdvancedRouteCalculator
{
    /// <summary>
    /// Calculates difficulty for all segments in a route and updates the RouteSegmentDetail records.
    /// </summary>
    procedure CalculateRouteSegments(RouteCode: Code[20]; RouteDate: Date)
    var
        SegmentDetail: Record "Route Segment Detail";
        DifficultyEngine: Codeunit "Geographic Difficulty Engine";
        DifficultyScore: Integer;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        TotalDifficulty: Decimal;
        TotalDistance: Decimal;
        TotalTransitTime: Decimal;
    begin
        IntEvents.OnBeforeCalculateRouteSegments(RouteCode, IsHandled);
        if IsHandled then
            exit;

        SegmentDetail.SetRange("Route Code", RouteCode);
        if SegmentDetail.FindSet(true) then
            repeat
                DifficultyScore := DifficultyEngine.CalculateDifficultyScore(
                    SegmentDetail."Challenge Type",
                    SegmentDetail."Elevation Gain (m)",
                    SegmentDetail."Has Magical Barrier"
                );

                SegmentDetail."Difficulty Score" := DifficultyScore;
                SegmentDetail."Difficulty Level" := DifficultyEngine.ScoreToDifficultyLevel(DifficultyScore);
                SegmentDetail."Lunar Adjusted Difficulty" := DifficultyEngine.GetAdjustedDifficultyLevel(DifficultyScore, RouteDate);
                SegmentDetail."Cost Multiplier" := DifficultyEngine.GetCostMultiplier(DifficultyScore);

                // Adjust transit time for difficulty and lunar factors
                SegmentDetail."Adjusted Transit Time (Hours)" :=
                    SegmentDetail."Base Transit Time (Hours)" *
                    DifficultyEngine.GetTransitTimeFactor(DifficultyScore) *
                    DifficultyEngine.GetLunarDangerMultiplier(RouteDate);

                // Set lunar warning
                SegmentDetail."Lunar Warning" := CopyStr(DifficultyEngine.GetLunarWarningMessage(RouteDate), 1, 250);

                SegmentDetail.Modify(true);
            until SegmentDetail.Next() = 0;

        TotalDifficulty := GetOverallDifficulty(RouteCode).AsInteger();
        TotalDistance := GetTotalDistance(RouteCode);
        TotalTransitTime := GetTotalTransitTime(RouteCode);
        IntEvents.OnAfterCalculateRouteSegments(RouteCode, TotalDifficulty, TotalDistance, TotalTransitTime);
    end;

    /// <summary>
    /// Returns the overall difficulty level for a route (highest across all segments).
    /// </summary>
    procedure GetOverallDifficulty(RouteCode: Code[20]): Enum RouteDifficultyLevel
    var
        SegmentDetail: Record "Route Segment Detail";
        HighestDifficulty: Enum RouteDifficultyLevel;
    begin
        HighestDifficulty := RouteDifficultyLevel::" ";
        SegmentDetail.SetRange("Route Code", RouteCode);
        SegmentDetail.SetLoadFields("Lunar Adjusted Difficulty");
        if SegmentDetail.FindSet() then
            repeat
                if SegmentDetail."Lunar Adjusted Difficulty".AsInteger() > HighestDifficulty.AsInteger() then
                    HighestDifficulty := SegmentDetail."Lunar Adjusted Difficulty";
            until SegmentDetail.Next() = 0;

        exit(HighestDifficulty);
    end;

    /// <summary>
    /// Returns the total distance across all segments in a route.
    /// </summary>
    procedure GetTotalDistance(RouteCode: Code[20]): Decimal
    var
        SegmentDetail: Record "Route Segment Detail";
        TotalDist: Decimal;
    begin
        TotalDist := 0;
        SegmentDetail.SetRange("Route Code", RouteCode);
        SegmentDetail.SetLoadFields("Distance (km)");
        if SegmentDetail.FindSet() then
            repeat
                TotalDist += SegmentDetail."Distance (km)";
            until SegmentDetail.Next() = 0;

        exit(TotalDist);
    end;

    /// <summary>
    /// Returns the total adjusted transit time for a route.
    /// </summary>
    procedure GetTotalTransitTime(RouteCode: Code[20]): Decimal
    var
        SegmentDetail: Record "Route Segment Detail";
        TotalTime: Decimal;
    begin
        TotalTime := 0;
        SegmentDetail.SetRange("Route Code", RouteCode);
        SegmentDetail.SetLoadFields("Adjusted Transit Time (Hours)", "Customs Required", "Customs Delay (Days)");
        if SegmentDetail.FindSet() then
            repeat
                TotalTime += SegmentDetail."Adjusted Transit Time (Hours)";
                // Add customs delays
                if SegmentDetail."Customs Required" then
                    TotalTime += SegmentDetail."Customs Delay (Days)" * 24;
            until SegmentDetail.Next() = 0;

        exit(TotalTime);
    end;

    /// <summary>
    /// Returns the total estimated cost for a route.
    /// </summary>
    procedure GetTotalEstimatedCost(RouteCode: Code[20]): Decimal
    var
        SegmentDetail: Record "Route Segment Detail";
        TotalCost: Decimal;
    begin
        TotalCost := 0;
        SegmentDetail.SetRange("Route Code", RouteCode);
        SegmentDetail.SetLoadFields("Estimated Cost");
        if SegmentDetail.FindSet() then
            repeat
                TotalCost += SegmentDetail."Estimated Cost";
            until SegmentDetail.Next() = 0;

        exit(TotalCost);
    end;

    /// <summary>
    /// Populates RouteSegmentDetail records from the NimbusSupply RouteSegment table.
    /// Creates detailed entries with geographic challenge data for advanced calculation.
    /// </summary>
    procedure PopulateFromRouteSegments(RouteCode: Code[20])
    var
        RouteSegment: Record "Route Segment";
        SegmentDetail: Record "Route Segment Detail";
    begin
        RouteSegment.SetRange("Route Code", RouteCode);
        RouteSegment.SetLoadFields("Segment No.", "From Location Code", "To Location Code", "Distance (km)", "Transit Time (Hours)", "Transport Mode", "Sequence Order", "Difficulty Level");
        if RouteSegment.FindSet() then
            repeat
                if not SegmentDetail.Get(RouteCode, RouteSegment."Segment No.") then begin
                    SegmentDetail.Init();
                    SegmentDetail."Route Code" := RouteCode;
                    SegmentDetail."Segment No." := RouteSegment."Segment No.";
                    SegmentDetail."From Location Code" := RouteSegment."From Location Code";
                    SegmentDetail."To Location Code" := RouteSegment."To Location Code";
                    SegmentDetail."Distance (km)" := RouteSegment."Distance (km)";
                    SegmentDetail."Base Transit Time (Hours)" := RouteSegment."Transit Time (Hours)";
                    SegmentDetail."Transport Mode" := RouteSegment."Transport Mode";
                    SegmentDetail."Sequence Order" := RouteSegment."Sequence Order";
                    SegmentDetail."Difficulty Level" := RouteSegment."Difficulty Level";
                    SegmentDetail.Insert(true);
                end;
            until RouteSegment.Next() = 0;
    end;

    /// <summary>
    /// Compares portal vs. traditional route for cost and time.
    /// Returns true if portal route is recommended.
    /// </summary>
    procedure ComparePortalVsTraditional(RouteCode: Code[20]; ShipmentWeight: Decimal; var PortalCost: Decimal; var PortalTime: Decimal; var LandCost: Decimal; var LandTime: Decimal): Boolean
    var
        SegmentDetail: Record "Route Segment Detail";
        PortalService: Record "Portal Service";
        HasPortalOption: Boolean;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        PortalServiceCode: Code[20];
        RecommendPortal: Boolean;
        PortalDifficulty: Decimal;
        LandDifficulty: Decimal;
    begin
        IntEvents.OnBeforeCompareRoutes(RouteCode, '', IsHandled);
        if IsHandled then
            exit(false);

        // Calculate land route totals
        LandCost := GetTotalEstimatedCost(RouteCode);
        LandTime := GetTotalTransitTime(RouteCode);
        HasPortalOption := false;

        // Find best available portal service for this route
        PortalService.SetRange(Status, "Portal Service Status"::Active);
        PortalService.SetFilter("Max Weight (kg)", '>=%1', ShipmentWeight);
        if PortalService.FindSet() then begin
            HasPortalOption := true;
            PortalCost := PortalService."Base Cost";
            PortalTime := 0; // Portal transit is instant
            PortalServiceCode := PortalService.Code;
        end;

        // Recommend portal if available, cheaper or faster
        RecommendPortal := HasPortalOption and ((PortalCost <= LandCost) or (PortalTime < LandTime));

        PortalDifficulty := 0; // Portal has no difficulty
        LandDifficulty := GetOverallDifficulty(RouteCode).AsInteger();
        IntEvents.OnAfterCompareRoutes(RouteCode, PortalServiceCode, PortalDifficulty, LandDifficulty, RecommendPortal);

        exit(RecommendPortal);
    end;

    /// <summary>
    /// Validates a route for cultural commerce rules.
    /// Returns error messages for any violations found.
    /// </summary>
    procedure ValidateRouteCulturalRules(RouteCode: Code[20]): Text
    var
        SegmentDetail: Record "Route Segment Detail";
        Warnings: Text;
    begin
        Warnings := '';
        SegmentDetail.SetRange("Route Code", RouteCode);
        SegmentDetail.SetRange("Customs Required", true);
        SegmentDetail.SetLoadFields("Customs Required", "Segment No.", "From Location Code", "To Location Code", "Customs Notes");
        if SegmentDetail.FindSet() then
            repeat
                if Warnings <> '' then
                    Warnings += '; ';
                Warnings += StrSubstNo('Segment %1 (%2 to %3): %4',
                    SegmentDetail."Segment No.",
                    SegmentDetail."From Location Code",
                    SegmentDetail."To Location Code",
                    SegmentDetail."Customs Notes");
            until SegmentDetail.Next() = 0;

        exit(Warnings);
    end;
}
