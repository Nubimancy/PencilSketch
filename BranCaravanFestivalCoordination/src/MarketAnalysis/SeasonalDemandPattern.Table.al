namespace Nubimancy.CaravanFestival.MarketAnalysis;

table 52001 "Seasonal Demand Pattern"
{
    Caption = 'Seasonal Demand Pattern';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city for this seasonal pattern.';
            DataClassification = CustomerContent;
        }
        field(11; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category for this seasonal pattern.';
            DataClassification = CustomerContent;
            TableRelation = "Item Category".Code;
        }
        field(20; Year; Integer)
        {
            Caption = 'Year';
            ToolTip = 'Specifies the year for the seasonal data.';
            DataClassification = CustomerContent;
        }
        field(21; Quarter; Integer)
        {
            Caption = 'Quarter';
            ToolTip = 'Specifies the quarter (1-4) for the seasonal data.';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 4;
        }
        field(22; Month; Integer)
        {
            Caption = 'Month';
            ToolTip = 'Specifies the month (1-12) for the seasonal data.';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 12;
        }
        field(30; "Sales Quantity"; Decimal)
        {
            Caption = 'Sales Quantity';
            ToolTip = 'Specifies the total sales quantity for this period.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(31; "Sales Amount"; Decimal)
        {
            Caption = 'Sales Amount';
            ToolTip = 'Specifies the total sales amount for this period.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(32; "Average Unit Price"; Decimal)
        {
            Caption = 'Average Unit Price';
            ToolTip = 'Specifies the average unit price for this period.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(40; "Demand Level"; Enum "Market Demand Level")
        {
            Caption = 'Demand Level';
            ToolTip = 'Specifies the demand level for this seasonal period.';
            DataClassification = CustomerContent;
        }
        field(50; "Seasonal Index"; Decimal)
        {
            Caption = 'Seasonal Index';
            ToolTip = 'Specifies the seasonal index relative to the annual average (1.0 = average).';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
        }
        field(60; "Forecast Quantity"; Decimal)
        {
            Caption = 'Forecast Quantity';
            ToolTip = 'Specifies the forecasted quantity for the next occurrence of this period.';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(70; "Is Peak Season"; Boolean)
        {
            Caption = 'Is Peak Season';
            ToolTip = 'Specifies whether this period is identified as a peak demand season.';
            DataClassification = CustomerContent;
        }
        field(80; "Pattern Confidence Pct"; Decimal)
        {
            Caption = 'Pattern Confidence %';
            ToolTip = 'Specifies the statistical confidence in this seasonal pattern.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(CityPeriod; "City Code", "Item Category Code", Year, Quarter)
        {
        }
        key(SeasonalIndex; "City Code", "Item Category Code", "Seasonal Index")
        {
        }
    }
}
