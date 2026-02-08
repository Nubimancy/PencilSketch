namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

table 64002 RoutePlanSegment
{
    Caption = 'Route Plan Segment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; RouteNo; Code[20])
        {
            Caption = 'Route No.';
            ToolTip = 'Specifies the route that this segment belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = MultiModalRoutePlan.RouteNo;
        }
        field(2; SegmentNo; Integer)
        {
            Caption = 'Segment No.';
            ToolTip = 'Specifies the sequence number of this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; TransportModeCode; Code[20])
        {
            Caption = 'Transport Mode Code';
            ToolTip = 'Specifies the transport mode for this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = TransportMode.Code;
        }
        field(10; FromLocationCode; Code[20])
        {
            Caption = 'From Location Code';
            ToolTip = 'Specifies the starting location for this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(11; ToLocationCode; Code[20])
        {
            Caption = 'To Location Code';
            ToolTip = 'Specifies the ending location for this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(20; DistanceMiles; Decimal)
        {
            Caption = 'Distance (Miles)';
            ToolTip = 'Specifies the distance in miles for this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(21; DurationDays; Decimal)
        {
            Caption = 'Duration (Days)';
            ToolTip = 'Specifies the estimated duration in days for this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(22; Cost; Decimal)
        {
            Caption = 'Cost';
            ToolTip = 'Specifies the estimated cost for this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(23; PreservationImpactPct; Decimal)
        {
            Caption = 'Preservation Impact %';
            ToolTip = 'Specifies the preservation degradation percentage for this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(30; ClimateZone; Code[20])
        {
            Caption = 'Climate Zone';
            ToolTip = 'Specifies the climate zone traversed in this segment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; RequiresPortalAccess; Boolean)
        {
            Caption = 'Requires Portal Access';
            ToolTip = 'Specifies if this segment requires portal access.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; RequiresPortAccess; Boolean)
        {
            Caption = 'Requires Port Access';
            ToolTip = 'Specifies if this segment requires port access.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; RouteNo, SegmentNo)
        {
            Clustered = true;
        }
    }
}
