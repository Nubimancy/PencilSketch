namespace Nubimancy.PortalShop.Optimization;

table 61005 LocationDemandProfile
{
    Caption = 'Location Demand Profile';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this demand profile.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location for this demand profile.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(3; ItemCategoryCode; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category for this demand profile.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Item Category";
        }
        field(4; PeriodStartDate; Date)
        {
            Caption = 'Period Start Date';
            ToolTip = 'Specifies the start date of the analysis period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; PeriodEndDate; Date)
        {
            Caption = 'Period End Date';
            ToolTip = 'Specifies the end date of the analysis period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; TotalSalesQty; Decimal)
        {
            Caption = 'Total Sales Qty';
            ToolTip = 'Specifies the total quantity sold in this period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; TotalSalesAmount; Decimal)
        {
            Caption = 'Total Sales Amount';
            ToolTip = 'Specifies the total sales amount in this period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; DemandTrendPct; Decimal)
        {
            Caption = 'Demand Trend %';
            ToolTip = 'Specifies the percentage change in demand compared to prior period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; SeasonCode; Code[10])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season applicable to this demand profile.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; CulturalPreferenceScore; Decimal)
        {
            Caption = 'Cultural Preference Score';
            ToolTip = 'Specifies the cultural preference score for this item category at this location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(11; RebalanceRecommended; Boolean)
        {
            Caption = 'Rebalance Recommended';
            ToolTip = 'Specifies whether inventory rebalancing is recommended for this category at this location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; RecommendedQtyAdjustment; Decimal)
        {
            Caption = 'Recommended Qty Adjustment';
            ToolTip = 'Specifies the recommended quantity adjustment for rebalancing.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(LocationCategory; "Location Code", "Item Category Code", "Period Start Date")
        {
        }
    }
}
