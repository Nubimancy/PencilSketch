namespace Nubimancy.CaravanFestival.MarketAnalysis;

table 52000 "City Market Analysis"
{
    Caption = 'City Market Analysis';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this market analysis record.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city this market analysis applies to.';
            DataClassification = CustomerContent;
        }
        field(11; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item or service category being analyzed.';
            DataClassification = CustomerContent;
            TableRelation = "Item Category".Code;
        }
        field(20; "Average Price"; Decimal)
        {
            Caption = 'Average Price';
            ToolTip = 'Specifies the average price of this item category in the city.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(21; "Min Price"; Decimal)
        {
            Caption = 'Min Price';
            ToolTip = 'Specifies the minimum observed price for this category in the city.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(22; "Max Price"; Decimal)
        {
            Caption = 'Max Price';
            ToolTip = 'Specifies the maximum observed price for this category in the city.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(30; "Demand Level"; Enum "Market Demand Level")
        {
            Caption = 'Demand Level';
            ToolTip = 'Specifies the current demand level for this category in the city.';
            DataClassification = CustomerContent;
        }
        field(31; "Demand Score"; Decimal)
        {
            Caption = 'Demand Score';
            ToolTip = 'Specifies the calculated demand score (0-100) for this category.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(40; "Total Sales Qty"; Decimal)
        {
            Caption = 'Total Sales Qty';
            ToolTip = 'Specifies the total quantity sold for this category in the city.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(41; "Total Sales Amount"; Decimal)
        {
            Caption = 'Total Sales Amount';
            ToolTip = 'Specifies the total sales revenue for this category in the city.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(50; "Competitor Count"; Integer)
        {
            Caption = 'Competitor Count';
            ToolTip = 'Specifies the number of known competitors for this category in the city.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(51; "Market Saturation Pct"; Decimal)
        {
            Caption = 'Market Saturation %';
            ToolTip = 'Specifies the estimated market saturation percentage.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(60; "Analysis Date"; Date)
        {
            Caption = 'Analysis Date';
            ToolTip = 'Specifies the date this analysis was last calculated.';
            DataClassification = CustomerContent;
        }
        field(61; "Period Start Date"; Date)
        {
            Caption = 'Period Start Date';
            ToolTip = 'Specifies the start date of the analysis period.';
            DataClassification = CustomerContent;
        }
        field(62; "Period End Date"; Date)
        {
            Caption = 'Period End Date';
            ToolTip = 'Specifies the end date of the analysis period.';
            DataClassification = CustomerContent;
        }
        field(70; "Supply Level"; Enum "Market Demand Level")
        {
            Caption = 'Supply Level';
            ToolTip = 'Specifies the current supply level for this category in the city.';
            DataClassification = CustomerContent;
        }
        field(80; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            ToolTip = 'Specifies the realm this city belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(CityCategory; "City Code", "Item Category Code")
        {
        }
        key(DemandLevel; "Demand Level", "City Code")
        {
        }
        key(AnalysisDate; "Analysis Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "City Code", "Item Category Code", "Demand Level")
        {
        }
    }
}
