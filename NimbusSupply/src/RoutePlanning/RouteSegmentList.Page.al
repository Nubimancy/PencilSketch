namespace Nimbus.Supply.RoutePlanning;

/// <summary>
/// List page for Route Segments
/// </summary>
page 81012 RouteSegmentList
{
    Caption = 'Route Segments';
    PageType = List;
    SourceTable = RouteSegment;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(RouteCode; Rec.RouteCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route code.';
                }
                field(SegmentNo; Rec.SegmentNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the segment number.';
                }
                field(FromLocationName; Rec.FromLocationName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the starting location.';
                }
                field(ToLocationName; Rec.ToLocationName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ending location.';
                }
                field(TransportMethod; Rec.TransportMethod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transport method for this segment.';
                }
                field(Distance; Rec.Distance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the segment distance.';
                }
                field(EstimatedDuration; Rec.EstimatedDuration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated duration.';
                }
                field(RequiresTransfer; Rec.RequiresTransfer)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether transfer is required.';
                }
            }
        }
    }
}
