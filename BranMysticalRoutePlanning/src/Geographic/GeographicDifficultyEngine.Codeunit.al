namespace Nubimancy.MysticalRoute.Geographic;

using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.CoreFoundation.Lunar;
using Nubimancy.Supply.Setup;

/// <summary>
/// Scores route segments by geographic challenge including elevation, climate, and magical barriers.
/// Integrates with Nimbus Core Lunar Cycle for dual dark moon route danger adjustments.
/// </summary>
codeunit 50000 "Geographic Difficulty Engine"
{
    /// <summary>
    /// Calculates the total difficulty score for a set of geographic challenges.
    /// Score thresholds: 0-25 = Green, 26-50 = Yellow, 51-75 = Orange, 76+ = Red.
    /// </summary>
    procedure CalculateDifficultyScore(ChallengeType: Enum "Geographic Challenge Type"; ElevationGain: Decimal; HasMagicalBarrier: Boolean): Integer
    var
        GeoChallengeSetup: Record "Geographic Challenge Setup";
        TotalScore: Integer;
    begin
        TotalScore := 0;

        GeoChallengeSetup.SetRange("Challenge Type", ChallengeType);
        if GeoChallengeSetup.FindFirst() then begin
            TotalScore := GeoChallengeSetup."Base Difficulty Points";

            // Add elevation contribution
            if ElevationGain > 0 then
                TotalScore += Round(ElevationGain / 100 * GeoChallengeSetup."Elevation Modifier", 1);

            // Add climate contribution
            TotalScore += Round(GeoChallengeSetup."Climate Modifier", 1);

            // Add magical barrier contribution
            if HasMagicalBarrier then
                TotalScore += Round(GeoChallengeSetup."Magical Barrier Modifier", 1);
        end;

        exit(TotalScore);
    end;

    /// <summary>
    /// Converts a numeric difficulty score to a RouteDifficultyLevel enum.
    /// Score thresholds: 0-25 = Green, 26-50 = Yellow, 51-75 = Orange, 76+ = Red.
    /// </summary>
    procedure ScoreToDifficultyLevel(DifficultyScore: Integer): Enum RouteDifficultyLevel
    begin
        case true of
            DifficultyScore <= 25:
                exit(RouteDifficultyLevel::Green);
            DifficultyScore <= 50:
                exit(RouteDifficultyLevel::Yellow);
            DifficultyScore <= 75:
                exit(RouteDifficultyLevel::Orange);
            else
                exit(RouteDifficultyLevel::Red);
        end;
    end;

    /// <summary>
    /// Returns the cost multiplier for a given difficulty score.
    /// </summary>
    procedure GetCostMultiplier(DifficultyScore: Integer): Decimal
    var
        GeoChallengeSetup: Record "Geographic Challenge Setup";
    begin
        GeoChallengeSetup.SetFilter("Min Score Threshold", '<=%1', DifficultyScore);
        GeoChallengeSetup.SetFilter("Max Score Threshold", '>=%1', DifficultyScore);
        if GeoChallengeSetup.FindFirst() then
            exit(GeoChallengeSetup."Cost Multiplier");

        // Default multipliers based on score ranges
        case true of
            DifficultyScore <= 25:
                exit(1.0);
            DifficultyScore <= 50:
                exit(1.3);
            DifficultyScore <= 75:
                exit(1.6);
            else
                exit(2.0);
        end;
    end;

    /// <summary>
    /// Returns the transit time factor for a given difficulty score.
    /// </summary>
    procedure GetTransitTimeFactor(DifficultyScore: Integer): Decimal
    var
        GeoChallengeSetup: Record "Geographic Challenge Setup";
    begin
        GeoChallengeSetup.SetFilter("Min Score Threshold", '<=%1', DifficultyScore);
        GeoChallengeSetup.SetFilter("Max Score Threshold", '>=%1', DifficultyScore);
        if GeoChallengeSetup.FindFirst() then
            exit(GeoChallengeSetup."Transit Time Factor");

        case true of
            DifficultyScore <= 25:
                exit(1.0);
            DifficultyScore <= 50:
                exit(1.15);
            DifficultyScore <= 75:
                exit(1.3);
            else
                exit(1.5);
        end;
    end;

    /// <summary>
    /// Checks if a dual dark moon conjunction is active or approaching for a given date.
    /// Both Silvara and Coprus must be in New phase = dual dark moon.
    /// Returns the danger multiplier (1.0 = normal, 2.0 = dual dark moon).
    /// </summary>
    procedure GetLunarDangerMultiplier(RouteDate: Date): Decimal
    var
        LunarEngine: Codeunit "Lunar Cycle Engine";
        SilvaraPhase: Enum "Cycle Phase";
        CoprusPhase: Enum "Cycle Phase";
    begin
        SilvaraPhase := LunarEngine.CalculatePhase(RouteDate, "Moon Type"::Silvara);
        CoprusPhase := LunarEngine.CalculatePhase(RouteDate, "Moon Type"::Coprus);

        // Dual dark moon: both moons in New phase
        if (SilvaraPhase = "Cycle Phase"::New) and (CoprusPhase = "Cycle Phase"::New) then
            exit(2.0);

        // Near conjunction: one New, other Waning Crescent or Waxing Crescent
        if (SilvaraPhase = "Cycle Phase"::New) or (CoprusPhase = "Cycle Phase"::New) then begin
            if (SilvaraPhase = "Cycle Phase"::"Waning Crescent") or
               (CoprusPhase = "Cycle Phase"::"Waning Crescent") or
               (SilvaraPhase = "Cycle Phase"::"Waxing Crescent") or
               (CoprusPhase = "Cycle Phase"::"Waxing Crescent") then
                exit(1.5);
        end;

        exit(1.0);
    end;

    /// <summary>
    /// Returns true if a dual dark moon conjunction is active on the given date.
    /// </summary>
    procedure IsDualDarkMoon(RouteDate: Date): Boolean
    var
        LunarEngine: Codeunit "Lunar Cycle Engine";
    begin
        exit(
            (LunarEngine.CalculatePhase(RouteDate, "Moon Type"::Silvara) = "Cycle Phase"::New) and
            (LunarEngine.CalculatePhase(RouteDate, "Moon Type"::Coprus) = "Cycle Phase"::New)
        );
    end;

    /// <summary>
    /// Calculates the adjusted difficulty level considering lunar dangers.
    /// A dual dark moon conjunction can elevate difficulty by one or two levels.
    /// </summary>
    procedure GetAdjustedDifficultyLevel(BaseDifficultyScore: Integer; RouteDate: Date): Enum RouteDifficultyLevel
    var
        LunarMultiplier: Decimal;
        AdjustedScore: Integer;
    begin
        LunarMultiplier := GetLunarDangerMultiplier(RouteDate);
        AdjustedScore := Round(BaseDifficultyScore * LunarMultiplier, 1);
        exit(ScoreToDifficultyLevel(AdjustedScore));
    end;

    /// <summary>
    /// Generates a lunar warning message for route planning if applicable.
    /// </summary>
    procedure GetLunarWarningMessage(RouteDate: Date): Text
    var
        LunarMultiplier: Decimal;
    begin
        LunarMultiplier := GetLunarDangerMultiplier(RouteDate);

        if LunarMultiplier >= 2.0 then
            exit('Dual dark moon conjunction active: Route danger elevated (2.0x danger multiplier). Extra caution required.');

        if LunarMultiplier >= 1.5 then
            exit('Dual dark moon conjunction approaching: Route danger elevated (1.5x danger multiplier).');

        exit('');
    end;

    /// <summary>
    /// Returns the cumulative difficulty score for multiple challenge types.
    /// Used when a route segment crosses multiple geographic challenges.
    /// </summary>
    procedure CalculateCumulativeScore(var ChallengeTypes: List of [Enum "Geographic Challenge Type"]): Integer
    var
        GeoChallengeSetup: Record "Geographic Challenge Setup";
        ChallengeType: Enum "Geographic Challenge Type";
        TotalScore: Integer;
    begin
        TotalScore := 0;
        foreach ChallengeType in ChallengeTypes do begin
            GeoChallengeSetup.SetRange("Challenge Type", ChallengeType);
            if GeoChallengeSetup.FindFirst() then
                TotalScore += GeoChallengeSetup."Base Difficulty Points";
        end;
        exit(TotalScore);
    end;
}
