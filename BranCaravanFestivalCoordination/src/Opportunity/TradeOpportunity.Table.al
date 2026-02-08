namespace Nubimancy.CaravanFestival.Opportunity;

using Nubimancy.CaravanFestival.MarketAnalysis;

table 52030 TradeOpportunity
{
    Caption = 'Trade Opportunity';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this trade opportunity.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the trade opportunity.';
            DataClassification = CustomerContent;
        }
        field(20; OpportunityType; Enum "Opportunity Type")
        {
            Caption = 'Opportunity Type';
            ToolTip = 'Specifies the type of trade opportunity identified.';
            DataClassification = CustomerContent;
        }
        field(21; Status; Enum "Opportunity Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the trade opportunity.';
            DataClassification = CustomerContent;
        }
        field(30; SourceCityCode; Code[20])
        {
            Caption = 'Source City Code';
            ToolTip = 'Specifies the source city (buy/supply side) of the opportunity.';
            DataClassification = CustomerContent;
        }
        field(31; TargetCityCode; Code[20])
        {
            Caption = 'Target City Code';
            ToolTip = 'Specifies the target city (sell/demand side) of the opportunity.';
            DataClassification = CustomerContent;
        }
        field(40; ItemCategoryCode; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category for this opportunity.';
            DataClassification = CustomerContent;
            TableRelation = "Item Category".Code;
        }
        field(50; SourcePrice; Decimal)
        {
            Caption = 'Source Price';
            ToolTip = 'Specifies the average price at the source city.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(51; TargetPrice; Decimal)
        {
            Caption = 'Target Price';
            ToolTip = 'Specifies the average price at the target city.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(52; PriceDifferentialPct; Decimal)
        {
            Caption = 'Price Differential %';
            ToolTip = 'Specifies the price differential percentage between source and target.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(60; EstimatedRevenue; Decimal)
        {
            Caption = 'Estimated Revenue';
            ToolTip = 'Specifies the estimated revenue potential for this opportunity.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(61; EstimatedProfit; Decimal)
        {
            Caption = 'Estimated Profit';
            ToolTip = 'Specifies the estimated profit after route costs.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(70; IdentifiedDate; Date)
        {
            Caption = 'Identified Date';
            ToolTip = 'Specifies when this opportunity was first identified.';
            DataClassification = CustomerContent;
        }
        field(71; LastEvaluatedDate; Date)
        {
            Caption = 'Last Evaluated Date';
            ToolTip = 'Specifies when this opportunity was last evaluated.';
            DataClassification = CustomerContent;
        }
        field(80; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the recommended route for this opportunity.';
            DataClassification = CustomerContent;
        }
        field(90; RecommendedAction; Text[500])
        {
            Caption = 'Recommended Action';
            ToolTip = 'Specifies the recommended action for this opportunity.';
            DataClassification = CustomerContent;
        }
        field(100; DemandLevel; Enum "Market Demand Level")
        {
            Caption = 'Demand Level';
            ToolTip = 'Specifies the demand level at the target city.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(StatusKey; Status, "Opportunity Type")
        {
        }
        key(CityKey; "Source City Code", "Target City Code")
        {
        }
        key(DateKey; "Identified Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", Description, Status, "Opportunity Type")
        {
        }
    }
}
