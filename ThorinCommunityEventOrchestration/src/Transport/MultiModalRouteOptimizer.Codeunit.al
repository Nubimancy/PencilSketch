namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;
using Thorin.EventOrchestration;

codeunit 64000 Multi-ModalRouteOptimizer
{
    /// <summary>
    /// Optimizes a multi-modal route based on cost, speed, preservation requirements, and destination access.
    /// Decision criteria: cost vs. speed vs. preservation balance for optimal delivery.
    /// </summary>
    procedure OptimizeRoute(var RoutePlan: Record "Multi-Modal Route Plan")
    var
        RouteSegment: Record "Route Plan Segment";
        TransportMode: Record TransportMode;
        OriginLocation: Record Location;
        DestLocation: Record Location;
        IntEvents: Codeunit IntegrationEvents;
        OptimalCost: Decimal;
        OptimalDuration: Decimal;
        OptimalPreservation: Decimal;
        IsHandled: Boolean;
        RouteErrInfo: ErrorInfo;
        RouteNoMustBeSpecifiedErr: Label 'Route number must be specified.';
        OriginMustBeSpecifiedErr: Label 'Origin location must be specified.';
        DestinationMustBeSpecifiedErr: Label 'Destination location must be specified.';
        OriginLocationNotFoundErr: Label 'Origin location %1 not found.', Comment = '%1 = Origin Location Code';
        DestinationLocationNotFoundErr: Label 'Destination location %1 not found.', Comment = '%1 = Destination Location Code';
        RouteOptimizedMsg: Label 'Route %1 optimized: Cost=%2, Duration=%3 days, Preservation=%4%%', Comment = '%1 = Route No., %2 = Cost, %3 = Duration, %4 = Preservation';
    begin
        IntEvents.OnBeforeOptimizeMultiModalRoute(RoutePlan."Origin Location Code", RoutePlan."Destination Location Code", IsHandled);
        if IsHandled then
            exit;
        // Validate route plan
        if RoutePlan."Route No." = '' then begin
            RouteErrInfo.Title := 'Route Number Required';
            RouteErrInfo.Message := RouteNoMustBeSpecifiedErr;
            RouteErrInfo.AddNavigationAction('Open Routes');
            RouteErrInfo.AddAction('Create Route', Codeunit::"Multi-Modal Route Optimizer", 'CreateBackupRoute');
            Error(RouteErrInfo);
        end;

        if RoutePlan."Origin Location Code" = '' then begin
            RouteErrInfo.Title := 'Origin Location Required';
            RouteErrInfo.Message := OriginMustBeSpecifiedErr;
            RouteErrInfo.AddNavigationAction('Select Location');
            Error(RouteErrInfo);
        end;

        if RoutePlan."Destination Location Code" = '' then begin
            RouteErrInfo.Title := 'Destination Location Required';
            RouteErrInfo.Message := DestinationMustBeSpecifiedErr;
            RouteErrInfo.AddNavigationAction('Select Location');
            Error(RouteErrInfo);
        end;

        // Get location access capabilities
        if not OriginLocation.Get(RoutePlan."Origin Location Code") then begin
            RouteErrInfo.Title := 'Origin Location Not Found';
            RouteErrInfo.Message := StrSubstNo(OriginLocationNotFoundErr, RoutePlan."Origin Location Code");
            RouteErrInfo.AddNavigationAction('Select Location');
            RouteErrInfo.AddAction('Create Route', Codeunit::"Multi-Modal Route Optimizer", 'CreateBackupRoute');
            Error(RouteErrInfo);
        end;

        if not DestLocation.Get(RoutePlan."Destination Location Code") then begin
            RouteErrInfo.Title := 'Destination Location Not Found';
            RouteErrInfo.Message := StrSubstNo(DestinationLocationNotFoundErr, RoutePlan."Destination Location Code");
            RouteErrInfo.AddNavigationAction('Select Location');
            RouteErrInfo.AddAction('Create Route', Codeunit::"Multi-Modal Route Optimizer", 'CreateBackupRoute');
            Error(RouteErrInfo);
        end;

        // Initialize optimization
        OptimalCost := 0;
        OptimalDuration := 0;
        OptimalPreservation := 100; // Start at 100% preservation

        // Calculate route segments based on available transport modes and location access
        CalculateRouteSegments(RoutePlan, OriginLocation, DestLocation, OptimalCost, OptimalDuration, OptimalPreservation);

        // Update route plan with optimized values
        RoutePlan."Total Cost" := OptimalCost;
        RoutePlan."Total Duration (Days)" := OptimalDuration;
        RoutePlan."Preservation Forecast %" := OptimalPreservation;
        RoutePlan."Last Updated" := CurrentDateTime;
        RoutePlan.Modify(true);

        Message(RouteOptimizedMsg,
            RoutePlan."Route No.", OptimalCost, OptimalDuration, OptimalPreservation);

        IntEvents.OnAfterOptimizeMultiModalRoute(RoutePlan, OptimalCost, OptimalDuration);
    end;

    /// <summary>
    /// Creates a backup route for a primary route with alternative transport modes.
    /// Backup routes pre-compute alternatives when primary mode fails.
    /// </summary>
    procedure CreateBackupRoute(PrimaryRoute: Record "Multi-Modal Route Plan")
    var
        BackupRoute: Record "Multi-Modal Route Plan";
        IntEvents: Codeunit IntegrationEvents;
        RouteNo: Code[20];
        EventNo: Code[20];
        IsHandled: Boolean;
        BackupRouteCreatedMsg: Label 'Backup route %1 created for primary route %2.', Comment = '%1 = Backup Route No., %2 = Primary Route No.';
    begin
        EventNo := ''; // Would be populated from the route context in production
        IntEvents.OnBeforeCreateRoutePlan(EventNo, IsHandled);
        if IsHandled then
            exit;

        // Generate backup route number
        RouteNo := PrimaryRoute."Route No." + '-BACKUP';

        // Create backup route
        BackupRoute.Init();
        BackupRoute."Route No." := RouteNo;
        BackupRoute.Description := 'Backup for ' + PrimaryRoute.Description;
        BackupRoute."Origin Location Code" := PrimaryRoute."Origin Location Code";
        BackupRoute."Destination Location Code" := PrimaryRoute."Destination Location Code";
        BackupRoute."Backup Route" := true;
        BackupRoute."Backup for Route No." := PrimaryRoute."Route No.";
        BackupRoute.Insert(true);

        // Optimize the backup route with alternative modes
        OptimizeRoute(BackupRoute);

        Message(BackupRouteCreatedMsg, RouteNo, PrimaryRoute."Route No.");

        IntEvents.OnAfterCreateRoutePlan(BackupRoute, EventNo);
    end;

    /// <summary>
    /// Evaluates weather conditions and triggers mode switching when primary route is unsafe.
    /// Weather and seasonal route adaptation with mode switching.
    /// </summary>
    procedure EvaluateWeatherAndAdaptRoute(var RoutePlan: Record "Multi-Modal Route Plan")
    var
        WeatherStatus: Option " ","Clear","Moderate","Severe","Impassable";
        SevereWeatherWarningMsg: Label 'Warning: Severe weather on route %1. Consider backup route.', Comment = '%1 = Route No.';
        RouteImpassableMsg: Label 'Route %1 impassable due to weather. Switching to backup route %2.', Comment = '%1 = Route No., %2 = Backup Route No.';
    begin
        // Simulate weather check (in production, integrate with climate/weather system)
        WeatherStatus := WeatherStatus::Clear;

        case WeatherStatus of
            WeatherStatus::Clear:
                RoutePlan."Current Weather Status" := RoutePlan."Current Weather Status"::Clear;
            WeatherStatus::Moderate:
                RoutePlan."Current Weather Status" := RoutePlan."Current Weather Status"::Moderate;
            WeatherStatus::Severe:
                begin
                    RoutePlan."Current Weather Status" := RoutePlan."Current Weather Status"::Severe;
                    Message(SevereWeatherWarningMsg, RoutePlan."Route No.");
                end;
            WeatherStatus::Impassable:
                begin
                    RoutePlan."Current Weather Status" := RoutePlan."Current Weather Status"::Impassable;
                    Message(RouteImpassableMsg,
                        RoutePlan."Route No.", RoutePlan."Backup for Route No.");
                end;
        end;

        RoutePlan.Modify(true);
    end;

    local procedure CalculateRouteSegments(RoutePlan: Record "Multi-Modal Route Plan"; OriginLoc: Record Location; DestLoc: Record Location; var TotalCost: Decimal; var TotalDuration: Decimal; var PreservationForecast: Decimal)
    var
        TransportMode: Record TransportMode;
        RouteSegment: Record "Route Plan Segment";
        SegmentNo: Integer;
    begin
        // This is a simplified calculation. In production, would use complex optimization algorithms.
        // Mode selection logic: cost, speed, preservation requirements, destination access

        SegmentNo := 10000;

        // Example: Direct portal if both locations have portal access (fastest but may impact preservation)
        if OriginLoc."Has Portal Access" and DestLoc."Has Portal Access" then begin
            if TransportMode.Get('PORTAL-DIRECT') then begin
                CreateSegment(RouteSegment, RoutePlan."Route No.", SegmentNo, 'PORTAL-DIRECT',
                    OriginLoc.Code, DestLoc.Code, 100, 0.5, 150, 10); // 100 miles, 0.5 days, 150 cost, 10% preservation impact
                TotalCost += 150;
                TotalDuration += 0.5;
                PreservationForecast -= 10;
                exit;
            end;
        end;

        // Example: Land route if road access
        if OriginLoc."Has Road Access" and DestLoc."Has Road Access" then begin
            if TransportMode.Get('LAND-CARAVAN') then begin
                CreateSegment(RouteSegment, RoutePlan."Route No.", SegmentNo, 'LAND-CARAVAN',
                    OriginLoc.Code, DestLoc.Code, 200, 3, 100, 5); // 200 miles, 3 days, 100 cost, 5% preservation impact
                TotalCost += 100;
                TotalDuration += 3;
                PreservationForecast -= 5;
            end;
        end;

        // Default preservation forecast
        if PreservationForecast < 0 then
            PreservationForecast := 0;
    end;

    local procedure CreateSegment(var RouteSegment: Record "Route Plan Segment"; RouteNo: Code[20]; SegmentNo: Integer; ModeCode: Code[20]; FromLoc: Code[20]; ToLoc: Code[20]; Distance: Decimal; Duration: Decimal; Cost: Decimal; PreservationImpact: Decimal)
    begin
        RouteSegment.Init();
        RouteSegment."Route No." := RouteNo;
        RouteSegment."Segment No." := SegmentNo;
        RouteSegment."Transport Mode Code" := ModeCode;
        RouteSegment."From Location Code" := FromLoc;
        RouteSegment."To Location Code" := ToLoc;
        RouteSegment."Distance (Miles)" := Distance;
        RouteSegment."Duration (Days)" := Duration;
        RouteSegment.Cost := Cost;
        RouteSegment."Preservation Impact %" := PreservationImpact;
        RouteSegment.Insert(true);
    end;
}
