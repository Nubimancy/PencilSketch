namespace Nubimancy.CoreFoundation.Cultural;

using Nubimancy.CoreFoundation.Geographic;

table 80050 TradeRelationship
{
    Caption = 'Trade Relationship';
    DataClassification = CustomerContent;

    fields
    {
        field(1; FromCityCode; Code[20])
        {
            Caption = 'From City Code';
            TableRelation = City.Code;
            ToolTip = 'Specifies the origin city in this trade relationship.';
        }
        field(2; ToCityCode; Code[20])
        {
            Caption = 'To City Code';
            TableRelation = City.Code;
            ToolTip = 'Specifies the destination city in this trade relationship.';
        }
        field(10; Status; Enum "Trade Relationship Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this trade relationship.';
        }
        field(20; TradeVolume; Decimal)
        {
            Caption = 'Trade Volume';
            MinValue = 0;
            ToolTip = 'Specifies the estimated annual trade volume between these cities.';
        }
        field(30; PrimaryGoods; Text[250])
        {
            Caption = 'Primary Goods';
            ToolTip = 'Specifies the primary goods traded between these cities.';
        }
        field(40; Distance(km); Decimal)
        {
            Caption = 'Distance (km)';
            MinValue = 0;
            DecimalPlaces = 1;
            ToolTip = 'Specifies the distance between the cities in kilometers.';
        }
        field(50; RiskLevel; Option)
        {
            Caption = 'Risk Level';
            OptionMembers = " ",Low,Medium,High,Extreme;
            OptionCaption = ' ,Low,Medium,High,Extreme';
            ToolTip = 'Specifies the risk level for trade along this route.';
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this trade relationship.';
        }
    }

    keys
    {
        key(PK; "From City Code", "To City Code")
        {
            Clustered = true;
        }
        key(StatusKey; Status)
        {
        }
        key(ByFromCity; "From City Code")
        {
            SumIndexFields = "Trade Volume";
        }
        key(ByToCity; "To City Code")
        {
            SumIndexFields = "Trade Volume";
        }
    }
}
