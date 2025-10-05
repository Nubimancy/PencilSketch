namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// List page for Cities
/// </summary>
page 80003 CityList
{
    Caption = 'Cities';
    PageType = List;
    SourceTable = City;
    CardPageId = CityCard;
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
