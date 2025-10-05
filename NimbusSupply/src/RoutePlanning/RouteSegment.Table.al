namespace Nimbus.Supply.RoutePlanning;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Route Segment - individual legs of multi-modal routes
/// </summary>
table 81003 RouteSegment
{
    Caption = 'Route Segment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            DataClassification = CustomerContent;
            TableRelation = Route;
            NotBlank = true;
        }
        field(2; SegmentNo; Integer)
        {
            Caption = 'Segment No.';
            DataClassification = CustomerContent;
        }
        field(10; FromLocationName; Text[100])
        {
            Caption = 'From Location Name';
            DataClassification = CustomerContent;
        }
        field(11; ToLocationName; Text[100])
        {
            Caption = 'To Location Name';
            DataClassification = CustomerContent;
        }
        field(12; WaypointCityCode; Code[20])
        {
            Caption = 'Waypoint City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(20; TransportMethod; Enum TransportMethod)
        {
            Caption = 'Transport Method';
            DataClassification = CustomerContent;
        }
        field(21; Distance; Decimal)
        {
            Caption = 'Distance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(22; EstimatedDuration; Duration)
        {
            Caption = 'Estimated Duration';
            DataClassification = CustomerContent;
        }
        field(30; RequiresTransfer; Boolean)
        {
            Caption = 'Requires Transfer';
            DataClassification = CustomerContent;
        }
        field(31; TransferFacilityName; Text[100])
        {
            Caption = 'Transfer Facility Name';
            DataClassification = CustomerContent;
        }
        field(32; TransferTime; Duration)
        {
            Caption = 'Transfer Time';
            DataClassification = CustomerContent;
        }
        field(40; SegmentCost; Decimal)
        {
            Caption = 'Segment Cost';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(41; DifficultyRating; Integer)
        {
            Caption = 'Difficulty Rating';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; RouteCode, SegmentNo)
        {
            Clustered = true;
        }
        key(Method; TransportMethod, Distance)
        {
        }
    }
}
