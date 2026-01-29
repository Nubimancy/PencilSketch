namespace Nubimancy.Supply.Route;

using Nubimancy.Supply.Setup;
using Nubimancy.Supply.Logistics;
using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Defines a supply route with origin, destination, and route characteristics.
/// </summary>
table 81010 RouteHeader
{
    Caption = 'Route Header';
    DataClassification = CustomerContent;
    LookupPageId = RouteList;
    DrillDownPageId = RouteList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the route.';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the route.';
            DataClassification = CustomerContent;
        }
        field(10; "Origin Location Code"; Code[10])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the origin location for the route.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(11; "Destination Location Code"; Code[10])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the destination location for the route.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(12; "Origin City Code"; Code[20])
        {
            Caption = 'Origin City Code';
            ToolTip = 'Specifies the origin city for the route.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(13; "Destination City Code"; Code[20])
        {
            Caption = 'Destination City Code';
            ToolTip = 'Specifies the destination city for the route.';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(20; "Distance (km)"; Decimal)
        {
            Caption = 'Distance (km)';
            ToolTip = 'Specifies the total distance of the route in kilometers.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(21; "Estimated Transit Time (Hours)"; Decimal)
        {
            Caption = 'Estimated Transit Time (Hours)';
            ToolTip = 'Specifies the estimated transit time in hours.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(30; "Difficulty Level"; Enum RouteDifficultyLevel)
        {
            Caption = 'Difficulty Level';
            ToolTip = 'Specifies the difficulty level of the route, affecting cost and transit time.';
            DataClassification = CustomerContent;
        }
        field(31; "Transport Mode"; Enum TransportMode)
        {
            Caption = 'Transport Mode';
            ToolTip = 'Specifies the primary transport mode for the route.';
            DataClassification = CustomerContent;
        }
        field(40; "Seasonal Availability"; Boolean)
        {
            Caption = 'Seasonal Availability';
            ToolTip = 'Specifies whether the route is only available seasonally.';
            DataClassification = CustomerContent;
        }
        field(41; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether the route is active and can be used.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(50; "No. of Segments"; Integer)
        {
            Caption = 'No. of Segments';
            ToolTip = 'Specifies the number of segments in the route.';
            FieldClass = FlowField;
            CalcFormula = count(RouteSegment where("Route Code" = field(Code)));
            Editable = false;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(Key2; "Origin Location Code", "Destination Location Code")
        {
        }
        key(Key3; "Difficulty Level")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, "Difficulty Level")
        {
        }
    }
}
