namespace Nubimancy.FighterProgression.PerformanceAnalytics;

using Nubimancy.FighterProgression.FighterProfile;

codeunit 54000 "Perf. Normalization Engine"
{
    /// Calculates the normalized score for a performance metric entry.
    /// Formula: Normalized = Raw Score x Arena Difficulty Factor x Opponent Strength Factor
    procedure CalculateNormalizedScore(var PerformanceMetric: Record "Performance Metric")
    begin
        PerformanceMetric."Normalized Score" :=
            PerformanceMetric."Raw Score" *
            PerformanceMetric."Arena Difficulty Factor" *
            PerformanceMetric."Opponent Strength Factor";
    end;

    /// Returns the standard arena difficulty factor based on arena type name.
    /// Volcanic = 1.5, Sea = 1.3, Desert = 1.2, Underground = 1.1, Mountain = 1.0
    procedure GetArenaDifficultyFactor(ArenaName: Text[100]): Decimal
    begin
        case true of
            ArenaName.Contains('Volcanic'):
                exit(1.5);
            ArenaName.Contains('Sea'):
                exit(1.3);
            ArenaName.Contains('Desert'):
                exit(1.2);
            ArenaName.Contains('Underground'):
                exit(1.1);
            ArenaName.Contains('Mountain'):
                exit(1.0);
            else
                exit(1.0);
        end;
    end;

    /// Returns the opponent strength factor.
    /// Difficult = 1.2, Moderate = 1.1, Easy = 0.9
    procedure GetOpponentStrengthFactor(OpponentDifficulty: Text[50]): Decimal
    begin
        case OpponentDifficulty of
            'Difficult':
                exit(1.2);
            'Moderate':
                exit(1.1);
            'Easy':
                exit(0.9);
            else
                exit(1.0);
        end;
    end;

    /// Normalizes all performance metrics for a given fighter across all arenas and seasons.
    procedure NormalizeFighterPerformance(FighterResourceNo: Code[20])
    var
        PerformanceMetric: Record "Performance Metric";
    begin
        PerformanceMetric.SetRange("Fighter Resource No.", FighterResourceNo);
        if PerformanceMetric.FindSet(true) then
            repeat
                CalculateNormalizedScore(PerformanceMetric);
                PerformanceMetric.Modify(true);
            until PerformanceMetric.Next() = 0;

        UpdateFighterOverallScore(FighterResourceNo);
    end;

    /// Updates the overall normalized performance score on the Resource (fighter) record.
    local procedure UpdateFighterOverallScore(FighterResourceNo: Code[20])
    var
        PerformanceMetric: Record "Performance Metric";
        Resource: Record Resource;
        TotalScore: Decimal;
        EntryCount: Integer;
    begin
        PerformanceMetric.SetRange("Fighter Resource No.", FighterResourceNo);
        PerformanceMetric.SetLoadFields("Normalized Score");
        if PerformanceMetric.FindSet() then
            repeat
                TotalScore += PerformanceMetric."Normalized Score";
                EntryCount += 1;
            until PerformanceMetric.Next() = 0;

        if Resource.Get(FighterResourceNo) then begin
            if EntryCount > 0 then
                Resource."Normalized Performance Score" := TotalScore / EntryCount
            else
                Resource."Normalized Performance Score" := 0;
            Resource.Modify(true);
        end;
    end;

    /// Calculates peer average score for a given rank tier and season.
    procedure CalculatePeerAverageScore(PeerRankTier: Text[50]; SeasonCode: Code[20]): Decimal
    var
        PerformanceMetric: Record "Performance Metric";
        TotalScore: Decimal;
        EntryCount: Integer;
    begin
        PerformanceMetric.SetRange("Peer Rank Tier", PeerRankTier);
        PerformanceMetric.SetRange("Season Code", SeasonCode);
        PerformanceMetric.SetLoadFields("Normalized Score");
        if PerformanceMetric.FindSet() then
            repeat
                TotalScore += PerformanceMetric."Normalized Score";
                EntryCount += 1;
            until PerformanceMetric.Next() = 0;

        if EntryCount > 0 then
            exit(TotalScore / EntryCount);

        exit(0);
    end;

    /// Detects rivalry patterns between two fighters based on match history.
    procedure DetectRivalry(Fighter1No: Code[20]; Fighter2No: Code[20]; var MatchCount: Integer; var AvgScoreDiff: Decimal): Boolean
    var
        Metric1: Record "Performance Metric";
        Metric2: Record "Performance Metric";
        TotalDiff: Decimal;
    begin
        MatchCount := 0;
        AvgScoreDiff := 0;

        Metric1.SetRange("Fighter Resource No.", Fighter1No);
        Metric1.SetLoadFields("Match Date", "Arena Code", "Normalized Score");
        if Metric1.FindSet() then
            repeat
                Metric2.SetRange("Fighter Resource No.", Fighter2No);
                Metric2.SetRange("Match Date", Metric1."Match Date");
                Metric2.SetRange("Arena Code", Metric1."Arena Code");
                Metric2.SetLoadFields("Normalized Score");
                if Metric2.FindFirst() then begin
                    MatchCount += 1;
                    TotalDiff += Abs(Metric1."Normalized Score" - Metric2."Normalized Score");
                end;
            until Metric1.Next() = 0;

        if MatchCount >= 3 then begin
            AvgScoreDiff := TotalDiff / MatchCount;
            exit(true);
        end;

        exit(false);
    end;
}
