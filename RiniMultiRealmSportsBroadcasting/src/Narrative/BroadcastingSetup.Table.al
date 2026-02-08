namespace Nubimancy.SportsBroadcasting.Narrative;

table 55099 BroadcastingSetup
{
    Caption = 'Broadcasting Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "Broadcasting Setup";
    LookupPageId = "Broadcasting Setup";

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }

        // Rivalry Detection Thresholds
        field(10; MinRivalryMatchups; Integer)
        {
            Caption = 'Min Rivalry Matchups';
            ToolTip = 'Specifies the minimum number of matchups required between two fighters to detect a rivalry pattern.';
            InitValue = 3;
            MinValue = 1;
        }
        field(11; MaxRivalryScoreDiff; Decimal)
        {
            Caption = 'Max Rivalry Score Diff';
            ToolTip = 'Specifies the maximum average score differential allowed for rivalry detection (indicates close matches).';
            InitValue = 10;
            MinValue = 0;
        }
        field(12; MinRivalryEngagementPct; Decimal)
        {
            Caption = 'Min Rivalry Engagement %';
            ToolTip = 'Specifies the minimum fan engagement percentage required for rivalry narratives.';
            InitValue = 150;
            MinValue = 0;
        }

        // Trending Score Weights
        field(20; AttendanceWeightPct; Decimal)
        {
            Caption = 'Attendance Weight %';
            ToolTip = 'Specifies the weight percentage for attendance in trending score calculation.';
            InitValue = 40;
            MinValue = 0;
            MaxValue = 100;
        }
        field(21; BroadcastViewsWeightPct; Decimal)
        {
            Caption = 'Broadcast Views Weight %';
            ToolTip = 'Specifies the weight percentage for broadcast views in trending score calculation.';
            InitValue = 30;
            MinValue = 0;
            MaxValue = 100;
        }
        field(22; SocialMentionsWeightPct; Decimal)
        {
            Caption = 'Social Mentions Weight %';
            ToolTip = 'Specifies the weight percentage for social media mentions in trending score calculation.';
            InitValue = 20;
            MinValue = 0;
            MaxValue = 100;
        }
        field(23; MerchandiseWeightPct; Decimal)
        {
            Caption = 'Merchandise Weight %';
            ToolTip = 'Specifies the weight percentage for merchandise sales in trending score calculation.';
            InitValue = 10;
            MinValue = 0;
            MaxValue = 100;
        }
        field(24; PeakTrendingThreshold; Decimal)
        {
            Caption = 'Peak Trending Threshold';
            ToolTip = 'Specifies the trending score threshold above which a narrative is considered at peak engagement.';
            InitValue = 150;
            MinValue = 0;
        }

        // Normalization Factors
        field(30; BroadcastViewsDivisor; Decimal)
        {
            Caption = 'Broadcast Views Divisor';
            ToolTip = 'Specifies the normalization divisor for broadcast views in trending score calculation.';
            InitValue = 100;
            MinValue = 1;
        }
        field(31; SocialMentionsDivisor; Decimal)
        {
            Caption = 'Social Mentions Divisor';
            ToolTip = 'Specifies the normalization divisor for social mentions in trending score calculation.';
            InitValue = 10;
            MinValue = 1;
        }
        field(32; MerchandiseSalesDivisor; Decimal)
        {
            Caption = 'Merchandise Sales Divisor';
            ToolTip = 'Specifies the normalization divisor for merchandise sales in trending score calculation.';
            InitValue = 1000;
            MinValue = 1;
        }

        // Promotional Priorities
        field(40; DefaultRivalryPriority; Integer)
        {
            Caption = 'Default Rivalry Priority';
            ToolTip = 'Specifies the default promotional priority level assigned to rivalry narratives.';
            InitValue = 7;
            MinValue = 0;
            MaxValue = 10;
        }
        field(41; DefaultMilestonePriority; Integer)
        {
            Caption = 'Default Milestone Priority';
            ToolTip = 'Specifies the default promotional priority level assigned to career milestone narratives.';
            InitValue = 8;
            MinValue = 0;
            MaxValue = 10;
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
        ValidateWeights();
    end;

    trigger OnModify()
    begin
        ValidateWeights();
    end;

    local procedure ValidateWeights()
    var
        TotalWeight: Decimal;
    begin
        TotalWeight := AttendanceWeightPct + BroadcastViewsWeightPct + SocialMentionsWeightPct + MerchandiseWeightPct;
        if TotalWeight <> 100 then
            Message('Warning: Trending score weights total %1% instead of 100%. Results may not be as expected.', TotalWeight);
    end;
}
