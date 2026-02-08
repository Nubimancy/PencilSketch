namespace Nubimancy.CaravanFestival.MarketAnalysis;

page 52099 MarketAnalysisSetup
{
    ApplicationArea = All;
    Caption = 'Market Analysis Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    AboutTitle = 'About Market Analysis Setup';
    AboutText = 'Configure thresholds for demand level classification, market saturation analysis, and opportunity detection in caravan festival market analysis.';
    SourceTable = "Market Analysis Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(DemandClassification)
            {
                Caption = 'Demand Classification';

                field(HighDemandThreshold; Rec.HighDemandThreshold)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the demand score threshold above which demand is classified as High.';
                }
                field(MediumDemandThreshold; Rec.MediumDemandThreshold)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the demand score threshold above which demand is classified as Medium (below High threshold).';
                }
                field(LowDemandThreshold; Rec.LowDemandThreshold)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the demand score threshold above which demand is classified as Low (below Medium threshold).';
                }
            }

            group(MarketEntry)
            {
                Caption = 'Market Entry Analysis';

                field(MarketSaturationThreshold; Rec.MarketSaturationThreshold)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the saturation percentage threshold above which market entry is considered risky.';
                }
                field(MinAcceptableDemand; Rec.MinAcceptableDemand)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum demand score required for market entry evaluation to be positive.';
                }
            }

            group(AnalysisSettings)
            {
                Caption = 'Analysis Settings';

                field(DefaultAnalysisPeriodDays; Rec.DefaultAnalysisPeriodDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default number of days to analyze for market trend calculations.';
                }
                field(HistoricalDataRetentionDays; Rec.HistoricalDataRetentionDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days to retain historical market analysis data before archival.';
                }
            }

            group(OpportunityDetection)
            {
                Caption = 'Opportunity Detection';

                field(OpportunityDemandGrowthPct; Rec.OpportunityDemandGrowthPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the demand growth percentage threshold for flagging market opportunities.';
                }
                field(OpportunityMinMarketSize; Rec.OpportunityMinMarketSize)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum market size required for opportunity detection.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
