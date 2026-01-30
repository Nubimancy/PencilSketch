namespace Nubimancy.FighterProgression.PerformanceAnalytics;

using Nubimancy.FighterProgression.FighterProfile;

table 54000 "Performance Metric"
{
    Caption = 'Performance Metric';
    DataClassification = CustomerContent;
    DrillDownPageId = "Perf. Analytics Workspace";
    LookupPageId = "Perf. Analytics Workspace";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this performance metric.';
        }
        field(2; "Fighter Resource No."; Code[20])
        {
            Caption = 'Fighter Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the fighter.';
        }
        field(3; "Arena Code"; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena where the performance was recorded.';
        }
        field(4; "Arena Name"; Text[100])
        {
            Caption = 'Arena Name';
            ToolTip = 'Specifies the name of the arena.';
        }
        field(5; "Season Code"; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season during which this metric was captured.';
        }
        field(10; "Match Date"; Date)
        {
            Caption = 'Match Date';
            ToolTip = 'Specifies the date of the match.';
        }
        field(11; "Match Record No."; Code[20])
        {
            Caption = 'Match Record No.';
            ToolTip = 'Specifies the match record number from the Tournament Brackets system.';
        }
        field(20; "Raw Score"; Decimal)
        {
            Caption = 'Raw Score';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the raw performance score before normalization.';
        }
        field(21; "Arena Difficulty Factor"; Decimal)
        {
            Caption = 'Arena Difficulty Factor';
            DecimalPlaces = 2;
            InitValue = 1;
            ToolTip = 'Specifies the difficulty weighting factor for the arena (e.g., Volcanic=1.5, Sea=1.3, Desert=1.2, Underground=1.1, Mountain=1.0).';
        }
        field(22; "Opponent Strength Factor"; Decimal)
        {
            Caption = 'Opponent Strength Factor';
            DecimalPlaces = 2;
            InitValue = 1;
            ToolTip = 'Specifies the opponent strength weighting factor (e.g., Difficult=1.2, Moderate=1.1, Easy=0.9).';
        }
        field(23; "Normalized Score"; Decimal)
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
        field(31; "Technique Used"; Text[100])
        {
            Caption = 'Technique Used';
            ToolTip = 'Specifies the primary technique used in this match.';
        }
        field(32; "Technique Effectiveness %"; Decimal)
        {
            Caption = 'Technique Effectiveness %';
            DecimalPlaces = 2;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies how effective the primary technique was in this match.';
        }
        field(40; "Arena Strength Rating"; Decimal)
        {
            Caption = 'Arena Strength Rating';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the fighters strength rating at this specific arena.';
        }
        field(41; "Arena Weakness Rating"; Decimal)
        {
            Caption = 'Arena Weakness Rating';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the fighters weakness rating at this specific arena.';
        }
        field(50; "Peer Rank Tier"; Text[50])
        {
            Caption = 'Peer Rank Tier';
            ToolTip = 'Specifies the peer rank tier for comparative analytics.';
        }
        field(51; "Peer Average Score"; Decimal)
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
        }
        key(MatchDate; "Match Date")
        {
        }
        key(FighterSeason; "Fighter Resource No.", "Season Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Fighter Resource No.", "Arena Code", "Match Date")
        {
        }
    }
}
