namespace Nubimancy.Supply.Route;

using Nubimancy.Supply.Setup;
using Nubimancy.Supply.Logistics;

/// <summary>
/// Defines an individual segment within a supply route.
/// </summary>
table 81011 RouteSegment
{
    Caption = 'Route Segment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route code this segment belongs to.';
            DataClassification = CustomerContent;
            TableRelation = RouteHeader.Code;
        }
        field(2; SegmentNo.; Integer)
        {
            Caption = 'Segment No.';
            ToolTip = 'Specifies the segment number within the route.';
            DataClassification = CustomerContent;
        }
        field(10; FromLocationCode; Code[10])
        {
            Caption = 'From Location Code';
            ToolTip = 'Specifies the starting location for this segment.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(11; ToLocationCode; Code[10])
        {
            Caption = 'To Location Code';
            ToolTip = 'Specifies the ending location for this segment.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(20; Distance(km); Decimal)
        {
            Caption = 'Distance (km)';
            ToolTip = 'Specifies the distance of this segment in kilometers.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(21; TransitTime(Hours); Decimal)
        {
            Caption = 'Transit Time (Hours)';
            ToolTip = 'Specifies the transit time for this segment in hours.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(30; DifficultyLevel; Enum RouteDifficultyLevel)
        {
            Caption = 'Difficulty Level';
            ToolTip = 'Specifies the difficulty level of this segment.';
            DataClassification = CustomerContent;
        }
        field(31; TransportMode; Enum TransportMode)
        {
            Caption = 'Transport Mode';
            ToolTip = 'Specifies the transport mode for this segment.';
            DataClassification = CustomerContent;
        }
        field(40; SequenceOrder; Integer)
        {
            Caption = 'Sequence Order';
            ToolTip = 'Specifies the order of this segment in the route sequence.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Route Code", "Segment No.")
        {
            Clustered = true;
        }
        key(Key2; "Route Code", "Sequence Order")
        {
        }
        key(ByRoute; "Route Code")
        {
            SumIndexFields = "Distance (km)", "Transit Time (Hours)";
        }
    }
}
