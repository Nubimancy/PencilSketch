namespace Nubimancy.CaravanFestival.MarketAnalysis;

table 52099 MarketAnalysisSetup
{
    Caption = 'Market Analysis Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "Market Analysis Setup";
    LookupPageId = "Market Analysis Setup";

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }

        // Demand Level Thresholds
        field(10; HighDemandThreshold; Decimal)
        {
            Caption = 'High Demand Threshold';
            ToolTip = 'Specifies the demand score threshold above which demand is classified as High.';
            InitValue = 80;
            MinValue = 0;
        }
        field(11; MediumDemandThreshold; Decimal)
        {
            Caption = 'Medium Demand Threshold';
            ToolTip = 'Specifies the demand score threshold above which demand is classified as Medium (below High threshold).';
            InitValue = 50;
            MinValue = 0;
        }
        field(12; LowDemandThreshold; Decimal)
        {
            Caption = 'Low Demand Threshold';
            ToolTip = 'Specifies the demand score threshold above which demand is classified as Low (below Medium threshold).';
            InitValue = 20;
            MinValue = 0;
        }

        // Market Entry Thresholds
        field(20; MarketSaturationThreshold; Decimal)
        {
            Caption = 'Market Saturation Threshold %';
            ToolTip = 'Specifies the saturation percentage threshold above which market entry is considered risky.';
            InitValue = 80;
            MinValue = 0;
            MaxValue = 100;
        }
        field(21; MinAcceptableDemand; Decimal)
        {
            Caption = 'Min Acceptable Demand';
            ToolTip = 'Specifies the minimum demand score required for market entry evaluation to be positive.';
            InitValue = 30;
            MinValue = 0;
        }

        // Analysis Settings
        field(30; DefaultAnalysisPeriodDays; Integer)
        {
            Caption = 'Default Analysis Period (Days)';
            ToolTip = 'Specifies the default number of days to analyze for market trend calculations.';
            InitValue = 90;
            MinValue = 1;
        }
        field(31; HistoricalDataRetentionDays; Integer)
        {
            Caption = 'Historical Data Retention (Days)';
            ToolTip = 'Specifies the number of days to retain historical market analysis data before archival.';
            InitValue = 365;
            MinValue = 30;
        }

        // Opportunity Detection
        field(40; OpportunityDemandGrowthPct; Decimal)
        {
            Caption = 'Opportunity Demand Growth %';
            ToolTip = 'Specifies the demand growth percentage threshold for flagging market opportunities.';
            InitValue = 25;
            MinValue = 0;
        }
        field(41; OpportunityMinMarketSize; Decimal)
        {
            Caption = 'Opportunity Min Market Size';
            ToolTip = 'Specifies the minimum market size required for opportunity detection.';
            InitValue = 1000;
            MinValue = 0;
        }
    }

    keys
    {
        key(PK; PrimaryKey)
        {
            Clustered = true;
        }
    }

    var
        RecordHasBeenRead: Boolean;

    procedure GetRecordOnce()
    begin
        if RecordHasBeenRead then
            exit;
        if not Get() then begin
            Init();
            Insert(true);
        end;
        RecordHasBeenRead := true;
    end;

    trigger OnInsert()
    begin
        TestField(PrimaryKey);
        ValidateThresholds();
    end;

    trigger OnModify()
    begin
        ValidateThresholds();
    end;

    local procedure ValidateThresholds()
    begin
        if (HighDemandThreshold <= MediumDemandThreshold) or (MediumDemandThreshold <= LowDemandThreshold) then
            Error('Demand thresholds must be in descending order: High (%1) > Medium (%2) > Low (%3)',
                HighDemandThreshold, MediumDemandThreshold, LowDemandThreshold);
    end;
}
