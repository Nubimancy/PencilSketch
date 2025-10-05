namespace Nimbus.Supply.RoutePlanning;

/// <summary>
/// List page for Routes
/// </summary>
page 81010 RouteList
{
    Caption = 'Routes';
    PageType = List;
    SourceTable = Route;
    CardPageId = RouteCard;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route description.';
                }
                field(FromCityCode; Rec.FromCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin city.';
                }
                field(ToCityCode; Rec.ToCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination city.';
                }
                field(PrimaryTransportMethod; Rec.PrimaryTransportMethod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary transport method.';
                }
                field(TotalDistance; Rec.TotalDistance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total distance.';
                }
                field(EstimatedTransitTime; Rec.EstimatedTransitTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated transit time.';
                }
                field(DifficultyRating; Rec.DifficultyRating)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty rating (0-10).';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this route is blocked.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Segments)
            {
                Caption = 'Route Segments';
                Image = Splits;
                RunObject = page RouteSegmentList;
                RunPageLink = RouteCode = field(Code);
                ToolTip = 'View route segments for multi-modal routing.';
                ApplicationArea = All;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Segments_Promoted; Segments)
                {
                }
            }
        }
    }
}
