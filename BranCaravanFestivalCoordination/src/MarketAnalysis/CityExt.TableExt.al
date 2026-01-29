namespace Nubimancy.CaravanFestival.MarketAnalysis;

using Nubimancy.CoreFoundation.Geographic;

tableextension 52000 "City Market Ext" extends City
{
    fields
    {
        field(52000; "Market Analysis Date"; Date)
        {
            Caption = 'Market Analysis Date';
            ToolTip = 'Specifies the date of the last market analysis for this city.';
            DataClassification = CustomerContent;
        }
        field(52001; "Dominant Demand Category"; Code[20])
        {
            Caption = 'Dominant Demand Category';
            ToolTip = 'Specifies the item category with the highest demand in this city.';
            DataClassification = CustomerContent;
            TableRelation = "Item Category".Code;
        }
        field(52002; "Overall Demand Level"; Enum "Market Demand Level")
        {
            Caption = 'Overall Demand Level';
            ToolTip = 'Specifies the overall market demand level for this city.';
            DataClassification = CustomerContent;
        }
        field(52003; "Competitive Landscape"; Text[250])
        {
            Caption = 'Competitive Landscape';
            ToolTip = 'Specifies a summary of the competitive landscape in this city.';
            DataClassification = CustomerContent;
        }
        field(52004; "Total Competitors"; Integer)
        {
            Caption = 'Total Competitors';
            ToolTip = 'Specifies the total number of known competitors in this city.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(52005; "Market Attractiveness Score"; Decimal)
        {
            Caption = 'Market Attractiveness Score';
            ToolTip = 'Specifies the calculated attractiveness score (0-100) for entering this market.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
    }
}
