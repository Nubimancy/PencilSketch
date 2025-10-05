namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Card page for City
/// </summary>
page 80004 CityCard
{
    Caption = 'City Card';
    PageType = Card;
    SourceTable = City;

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
                    ToolTip = 'Specifies the city code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city name.';
                }
                field(RealmCode; Rec.RealmCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm this city belongs to.';
                }
                field(Population; Rec.Population)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city population.';
                }
            }
            group(Classification)
            {
                Caption = 'Classification';

                field(GeographicType; Rec.GeographicType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the geographic type of the city.';
                }
                field(CulturalAffinity; Rec.CulturalAffinity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural affinity of the city.';
                }
            }
            group(Commerce)
            {
                Caption = 'Commerce';

                field(TradeHub; Rec.TradeHub)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this city is a trade hub.';
                }
                field(PortalGatewayAvailable; Rec.PortalGatewayAvailable)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a portal gateway is available in this city.';
                }
                field(CommerceRulesCode; Rec.CommerceRulesCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the commerce rules that apply to this city.';
                }
            }
            group(Location)
            {
                Caption = 'Location';

                field(CoordinateX; Rec.CoordinateX)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the X coordinate of the city.';
                }
                field(CoordinateY; Rec.CoordinateY)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Y coordinate of the city.';
                }
                field(CoordinateZ; Rec.CoordinateZ)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Z coordinate (elevation/dimensional layer).';
                }
            }
            group(Leadership)
            {
                Caption = 'Leadership';

                field(MayorName; Rec.MayorName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the city mayor or leader.';
                }
                field(MayorContact; Rec.MayorContact)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies contact information for the city mayor.';
                }
            }
            group(Details)
            {
                Caption = 'Details';

                field(EstablishedDate; Rec.EstablishedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the city was established.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this city is blocked.';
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
            action(TradeRelationships)
            {
                Caption = 'Trade Relationships';
                Image = Relationship;
                RunObject = page TradeRelationshipList;
                RunPageLink = FromCityCode = field(Code);
                ToolTip = 'View trade relationships for this city.';
                ApplicationArea = All;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(TradeRelationships_Promoted; TradeRelationships)
                {
                }
            }
        }
    }
}
