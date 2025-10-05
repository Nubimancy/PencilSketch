namespace Nimbus.CoreFoundation.Cities.Trade;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// List page for Trade Relationships
/// </summary>
page 80005 TradeRelationshipList
{
    Caption = 'Trade Relationships';
    PageType = List;
    SourceTable = TradeRelationship;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(FromCityCode; Rec.FromCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source city for this trade relationship.';
                }
                field(ToCityCode; Rec.ToCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination city for this trade relationship.';
                }
                field(RelationshipType; Rec.RelationshipType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of trade relationship.';
                }
                field(TradeVolumeRating; Rec.TradeVolumeRating)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the trade volume rating (0-10).';
                }
                field(TariffPercentage; Rec.TariffPercentage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tariff percentage applied to this trade route.';
                }
                field(EstablishedDate; Rec.EstablishedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this trade relationship was established.';
                }
                field(ExpirationDate; Rec.ExpirationDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this trade relationship expires.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this trade relationship is blocked.';
                }
            }
        }
    }
}
