namespace Nubimancy.FighterProgression.PerformanceAnalytics;

using Nubimancy.FighterProgression.FighterProfile;

table 54000 PerformanceMetric
{
    Caption = 'Performance Metric';
    DataClassification = CustomerContent;
    DrillDownPageId = "Perf. Analytics Workspace";
    LookupPageId = "Perf. Analytics Workspace";

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this performance metric.';
        }
        field(2; FighterResourceNo.; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the fighter.';
        }
        field(3; ArenaCode; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena where the performance was recorded.';
        }
        field(4; ArenaName; Text[100])
        {
            Caption = 'Arena Name';
            ToolTip = 'Specifies the name of the arena.';
        }
        field(5; SeasonCode; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season during which this metric was captured.';
        }
        field(10; MatchDate; Date)
        {
            Caption = 'Match Date';
            ToolTip = 'Specifies the date of the match.';
        }
        field(11; MatchRecordNo.; Code[20])
        {
            Caption = 'Match Record No.';
            ToolTip = 'Specifies the match record number from the Tournament Brackets system.';
        }
        field(20; RawScore; Decimal)
        {
            Caption = 'Raw Score';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the raw performance score before normalization.';
        }
        field(21; ArenaDifficultyFactor; Decimal)
        {
            Caption = 'Arena Difficulty Factor';
            DecimalPlaces = 2;
            InitValue = 1;
            ToolTip = 'Specifies the difficulty weighting factor for the arena (e.g., Volcanic=1.5, Sea=1.3, Desert=1.2, Underground=1.1, Mountain=1.0).';
        }
        field(22; OpponentStrengthFactor; Decimal)
        {
            Caption = 'Opponent Strength Factor';
            DecimalPlaces = 2;
            InitValue = 1;
            ToolTip = 'Specifies the opponent strength weighting factor (e.g., Difficult=1.2, Moderate=1.1, Easy=0.9).';
        }
        field(23; NormalizedScore; Decimal)
        {
            Caption = 'Normalized Score';
            DecimalPlaces = 2;
            Editable = false;
            ToolTip = 'Specifies the normalized score (Raw x Arena Difficulty x Opponent Strength).';
        }
        field(30; "Win"; Boolean)
        {
            Caption = 'Win';
            ToolTip = 'Specifies whether this match was a win.';
        }
        field(31; TechniqueUsed; Text[100])
        {
            Caption = 'Technique Used';
            ToolTip = 'Specifies the primary technique used in this match.';
        }
        field(32; TechniqueEffectiveness%; Decimal)
        {
            Caption = 'Technique Effectiveness %';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies how effective the primary technique was in this match.';
        }
        field(40; ArenaStrengthRating; Decimal)
        {
            Caption = 'Arena Strength Rating';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the fighters strength rating at this specific arena.';
        }
        field(41; ArenaWeaknessRating; Decimal)
        {
            Caption = 'Arena Weakness Rating';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the fighters weakness rating at this specific arena.';
        }
        field(50; PeerRankTier; Enum PeerRankTier)
        {
            Caption = 'Peer Rank Tier';
            ToolTip = 'Specifies the peer rank tier for comparative analytics (Bronze, Silver, Gold, Platinum, Diamond).';
        }
        field(51; PeerAverageScore; Decimal)
        {
            Caption = 'Peer Average Score';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the average normalized score for peer fighters at the same rank tier.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(FighterArena; "Fighter Resource No.", "Arena Code", "Season Code")
        {
            SumIndexFields = "Raw Score", "Normalized Score";
        }
        key(MatchDate; "Match Date")
        {
        }
        key(FighterSeason; "Fighter Resource No.", "Season Code")
        {
            SumIndexFields = "Raw Score", "Normalized Score";
        }
        key(ByFighter; "Fighter Resource No.")
        {
            SumIndexFields = "Raw Score", "Normalized Score";
        }
        key(ByPeerRankTier; "Peer Rank Tier", "Season Code")
        {
            SumIndexFields = "Normalized Score";
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Fighter Resource No.", "Arena Code", "Match Date")
        {
        }
    }
}
