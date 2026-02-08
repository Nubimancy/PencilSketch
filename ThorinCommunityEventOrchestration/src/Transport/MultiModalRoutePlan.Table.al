namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

table 64001 MultiModalRoutePlan
{
    Caption = 'Multi-Modal Route Plan';
    DataClassification = CustomerContent;

    fields
    {
        field(1; RouteNo; Code[20])
        {
            Caption = 'Route No.';
            ToolTip = 'Specifies the unique identifier for this route plan.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; OriginLocationCode; Code[20])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the starting location for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(4; DestinationLocationCode; Code[20])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the destination location for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(10; TotalDistanceMiles; Decimal)
        {
            Caption = 'Total Distance (Miles)';
            ToolTip = 'Specifies the total distance in miles for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(11; TotalDurationDays; Decimal)
        {
            Caption = 'Total Duration (Days)';
            ToolTip = 'Specifies the total estimated duration in days.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(12; TotalCost; Decimal)
        {
            Caption = 'Total Cost';
            ToolTip = 'Specifies the total estimated cost for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(13; PreservationForecastPct; Decimal)
        {
            Caption = 'Preservation Forecast %';
            ToolTip = 'Specifies the estimated preservation effectiveness at destination (0-100).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(20; PrimaryRoute; Boolean)
        {
            Caption = 'Primary Route';
            ToolTip = 'Specifies if this is the primary recommended route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; BackupRoute; Boolean)
        {
            Caption = 'Backup Route';
            ToolTip = 'Specifies if this is a backup alternative route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; BackupforRouteNo; Code[20])
        {
            Caption = 'Backup for Route No.';
            ToolTip = 'Specifies the route that this serves as a backup for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = MultiModalRoutePlan.RouteNo;
        }
        field(30; WeatherSensitive; Boolean)
        {
            Caption = 'Weather Sensitive';
            ToolTip = 'Specifies if this route is affected by weather conditions.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; CurrentWeatherStatus; Option)
        {
            Caption = 'Current Weather Status';
            ToolTip = 'Specifies the current weather status for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Clear","Moderate","Severe","Impassable";
            OptionCaption = ' ,Clear,Moderate,Severe,Impassable';
        }
        field(40; LastUpdated; DateTime)
        {
            Caption = 'Last Updated';
            ToolTip = 'Specifies when this route plan was last updated.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; RouteNo)
        {
            Clustered = true;
        }
        key(Locations; OriginLocationCode, DestinationLocationCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RouteNo, Description, OriginLocationCode, DestinationLocationCode)
        {
        }
    }
}
