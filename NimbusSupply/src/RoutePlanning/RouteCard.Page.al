namespace Nimbus.Supply.RoutePlanning;

/// <summary>
/// Card page for Route
/// </summary>
page 81011 RouteCard
{
    Caption = 'Route Card';
    PageType = Card;
    SourceTable = Route;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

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
            }
            group(Transport)
            {
                Caption = 'Transport';

                field(PrimaryTransportMethod; Rec.PrimaryTransportMethod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary transport method.';
                }
                field(MultiModal; Rec.MultiModal)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is a multi-modal route.';
                }
                field(SupportsPortalGateway; Rec.SupportsPortalGateway)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether portal gateway transport is available.';
                }
            }
            group(Distance)
            {
                Caption = 'Distance & Time';

                field(TotalDistance; Rec.TotalDistance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total distance.';
                }
                field(DistanceUnit; Rec.DistanceUnit)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the distance unit.';
                }
                field(EstimatedTransitTime; Rec.EstimatedTransitTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated transit time.';
                }
                field(MinimumTransitTime; Rec.MinimumTransitTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum transit time.';
                }
                field(MaximumTransitTime; Rec.MaximumTransitTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum transit time.';
                }
            }
            group(Difficulty)
            {
                Caption = 'Difficulty & Challenges';

                field(DifficultyRating; Rec.DifficultyRating)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty rating (0-10).';
                }
                field(GeographicChallenges; Rec.GeographicChallenges)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies geographic challenges on this route.';
                    MultiLine = true;
                }
            }
            group(Cost)
            {
                Caption = 'Cost';

                field(BaseCostAmount; Rec.BaseCostAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base cost for this route.';
                }
                field(CostPerUnitWeight; Rec.CostPerUnitWeight)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost per unit weight.';
                }
                field(CostPerUnitVolume; Rec.CostPerUnitVolume)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost per unit volume.';
                }
            }
            group(Suitability)
            {
                Caption = 'Suitability';

                field(PreservationSuitability; Rec.PreservationSuitability)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies preservation suitability rating (0-10).';
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this route is blocked.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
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
