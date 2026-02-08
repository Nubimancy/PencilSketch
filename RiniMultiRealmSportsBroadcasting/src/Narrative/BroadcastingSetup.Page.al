namespace Nubimancy.SportsBroadcasting.Narrative;

page 55099 BroadcastingSetup
{
    ApplicationArea = All;
    Caption = 'Broadcasting Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    AboutTitle = 'About Broadcasting Setup';
    AboutText = 'Configure thresholds and weights for narrative detection, fan engagement scoring, and promotional priorities in sports broadcasting.';
    SourceTable = "Broadcasting Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(RivalryDetection)
            {
                Caption = 'Rivalry Detection';

                field(MinRivalryMatchups; Rec.MinRivalryMatchups)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum number of matchups required between two fighters to detect a rivalry pattern.';
                }
                field(MaxRivalryScoreDiff; Rec.MaxRivalryScoreDiff)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum average score differential allowed for rivalry detection (indicates close matches).';
                }
                field(MinRivalryEngagementPct; Rec.MinRivalryEngagementPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum fan engagement percentage required for rivalry narratives.';
                }
            }

            group(TrendingScoreWeights)
            {
                Caption = 'Trending Score Weights';

                field(AttendanceWeightPct; Rec.AttendanceWeightPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the weight percentage for attendance in trending score calculation. Total weights should equal 100%.';
                }
                field(BroadcastViewsWeightPct; Rec.BroadcastViewsWeightPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the weight percentage for broadcast views in trending score calculation. Total weights should equal 100%.';
                }
                field(SocialMentionsWeightPct; Rec.SocialMentionsWeightPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the weight percentage for social media mentions in trending score calculation. Total weights should equal 100%.';
                }
                field(MerchandiseWeightPct; Rec.MerchandiseWeightPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the weight percentage for merchandise sales in trending score calculation. Total weights should equal 100%.';
                }
                field(PeakTrendingThreshold; Rec.PeakTrendingThreshold)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the trending score threshold above which a narrative is considered at peak engagement.';
                }
            }

            group(Normalization)
            {
                Caption = 'Normalization Factors';

                field(BroadcastViewsDivisor; Rec.BroadcastViewsDivisor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the normalization divisor for broadcast views (e.g., divide views by 100 to scale them appropriately).';
                }
                field(SocialMentionsDivisor; Rec.SocialMentionsDivisor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the normalization divisor for social mentions (e.g., divide mentions by 10 to scale them appropriately).';
                }
                field(MerchandiseSalesDivisor; Rec.MerchandiseSalesDivisor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the normalization divisor for merchandise sales (e.g., divide sales by 1000 to scale them appropriately).';
                }
            }

            group(PromotionalPriorities)
            {
                Caption = 'Promotional Priorities';

                field(DefaultRivalryPriority; Rec.DefaultRivalryPriority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default promotional priority level (0-10) assigned to rivalry narratives.';
                }
                field(DefaultMilestonePriority; Rec.DefaultMilestonePriority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default promotional priority level (0-10) assigned to career milestone narratives.';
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
