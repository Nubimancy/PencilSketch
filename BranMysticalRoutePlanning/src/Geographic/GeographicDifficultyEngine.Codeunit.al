namespace Nubimancy.MysticalRoute.Geographic;

using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.CoreFoundation.Lunar;
using Nubimancy.Supply.Setup;
using Bran.RoutePlanning;

/// <summary>
/// Scores route segments by geographic challenge including elevation, climate, and magical barriers.
/// Integrates with Nimbus Core Lunar Cycle for dual dark moon route danger adjustments.
/// </summary>
codeunit 50000 GeographicDifficultyEngine
{
    /// <summary>
    /// Calculates the total difficulty score for a set of geographic challenges.
    /// Score thresholds: 0-25 = Easy, 26-50 = Moderate, 51-75 = Difficult, 76-100 = Hazardous, 101+ = Extreme.
    /// </summary>
    procedure CalculateDifficultyScore(ChallengeType: Enum "Geographic Challenge Type"; ElevationGain: Decimal; HasMagicalBarrier: Boolean): Integer
    var
        GeoChallengeSetup: Record "Geographic Challenge Setup";
        TotalScore: Integer;
        IntEvents: Codeunit IntegrationEvents;
        DifficultyScore: Decimal;
        IsHandled: Boolean;
        RouteCode: Code[20];
    begin
        RouteCode := '';
        DifficultyScore := 0;
        IntEvents.OnBeforeCalculateDifficultyScore(ChallengeType, RouteCode, DifficultyScore, IsHandled);
        if IsHandled then
            exit(Round(DifficultyScore, 1));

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

        DifficultyScore := TotalScore;
        IntEvents.OnAfterCalculateDifficultyScore(ChallengeType, RouteCode, DifficultyScore);

        exit(Round(DifficultyScore, 1));
    end;

    /// <summary>
    /// Converts a numeric difficulty score to a RouteDifficultyLevel enum.
    /// Score thresholds: 0-25 = Easy, 26-50 = Moderate, 51-75 = Difficult, 76-100 = Hazardous, 101+ = Extreme.
    /// </summary>
    procedure ScoreToDifficultyLevel(DifficultyScore: Integer): Enum RouteDifficultyLevel
    var
        IntEvents: Codeunit IntegrationEvents;
        DifficultyLevel: Enum "Difficulty Level";
        IsHandled: Boolean;
    begin
        DifficultyLevel := "Difficulty Level"::Low;
        IntEvents.OnBeforeScoreToDifficultyLevel(DifficultyScore, DifficultyLevel, IsHandled);
        if IsHandled then
            exit(ConvertToRouteDifficultyLevel(DifficultyLevel));

        case true of
            DifficultyScore <= 25:
                DifficultyLevel := "Difficulty Level"::Low;
            DifficultyScore <= 50:
                DifficultyLevel := "Difficulty Level"::Moderate;
            DifficultyScore <= 75:
                DifficultyLevel := "Difficulty Level"::High;
            DifficultyScore <= 100:
                DifficultyLevel := "Difficulty Level"::Extreme;
            else
                DifficultyLevel := "Difficulty Level"::Extreme;
        end;

        IntEvents.OnAfterScoreToDifficultyLevel(DifficultyScore, DifficultyLevel);

        exit(ConvertToRouteDifficultyLevel(DifficultyLevel));
    end;

    local procedure ConvertToRouteDifficultyLevel(DifficultyLevel: Enum "Difficulty Level"): Enum RouteDifficultyLevel
    begin
        case DifficultyLevel of
            "Difficulty Level"::Low:
                exit(RouteDifficultyLevel::Easy);
            "Difficulty Level"::Moderate:
                exit(RouteDifficultyLevel::Moderate);
            "Difficulty Level"::High:
                exit(RouteDifficultyLevel::Difficult);
            "Difficulty Level"::Extreme:
                exit(RouteDifficultyLevel::Hazardous);
        end;
        // Note: The internal Difficulty Level enum only has 4 levels (Low/Moderate/High/Extreme)
        // Extreme maps to Hazardous. Very high scores (100+) that would be "Extreme" in the
        // RouteDifficultyLevel enum are handled by applying lunar multipliers or other modifiers.
    end;

    /// <summary>
    /// Returns the cost multiplier for a given difficulty score.
    /// </summary>
    procedure GetCostMultiplier(DifficultyScore: Integer): Decimal
    var
        GeoChallengeSetup: Record "Geographic Challenge Setup";
        IntEvents: Codeunit IntegrationEvents;
        Multiplier: Decimal;
        IsHandled: Boolean;
        DifficultyLevel: Enum "Difficulty Level";
    begin
        DifficultyLevel := ConvertScoreToDifficultyLevel(DifficultyScore);
        Multiplier := 1.0;
        IntEvents.OnBeforeGetCostMultiplier(DifficultyLevel, Multiplier, IsHandled);
        if IsHandled then
            exit(Multiplier);

        GeoChallengeSetup.SetFilter("Min Score Threshold", '<=%1', DifficultyScore);
        GeoChallengeSetup.SetFilter("Max Score Threshold", '>=%1', DifficultyScore);
        if GeoChallengeSetup.FindFirst() then begin
            Multiplier := GeoChallengeSetup."Cost Multiplier";
            IntEvents.OnAfterGetCostMultiplier(DifficultyLevel, Multiplier);
            exit(Multiplier);
        end;

        // Default multipliers based on score ranges
        case true of
            DifficultyScore <= 25:
                Multiplier := 1.0;
            DifficultyScore <= 50:
                Multiplier := 1.25;
            DifficultyScore <= 75:
                Multiplier := 1.5;
            DifficultyScore <= 100:
                Multiplier := 2.0;
            else
                Multiplier := 2.5;
        end;

        IntEvents.OnAfterGetCostMultiplier(DifficultyLevel, Multiplier);
        exit(Multiplier);
    end;

    local procedure ConvertScoreToDifficultyLevel(DifficultyScore: Integer): Enum "Difficulty Level"
    begin
        case true of
            DifficultyScore <= 25:
                exit("Difficulty Level"::Low);
            DifficultyScore <= 50:
                exit("Difficulty Level"::Moderate);
            DifficultyScore <= 75:
                exit("Difficulty Level"::High);
            else
                exit("Difficulty Level"::Extreme);
        end;
    end;

    /// <summary>
    /// Returns the transit time factor for a given difficulty score.
    /// </summary>
    procedure GetTransitTimeFactor(DifficultyScore: Integer): Decimal
    var
        GeoChallengeSetup: Record "Geographic Challenge Setup";
        IntEvents: Codeunit IntegrationEvents;
        Factor: Decimal;
        IsHandled: Boolean;
        DifficultyLevel: Enum "Difficulty Level";
    begin
        DifficultyLevel := ConvertScoreToDifficultyLevel(DifficultyScore);
        Factor := 1.0;
        IntEvents.OnBeforeGetTransitTimeFactor(DifficultyLevel, Factor, IsHandled);
        if IsHandled then
            exit(Factor);

        GeoChallengeSetup.SetFilter("Min Score Threshold", '<=%1', DifficultyScore);
        GeoChallengeSetup.SetFilter("Max Score Threshold", '>=%1', DifficultyScore);
        if GeoChallengeSetup.FindFirst() then begin
            Factor := GeoChallengeSetup."Transit Time Factor";
            IntEvents.OnAfterGetTransitTimeFactor(DifficultyLevel, Factor);
            exit(Factor);
        end;

        case true of
            DifficultyScore <= 25:
                Factor := 1.0;
            DifficultyScore <= 50:
                Factor := 1.15;
            DifficultyScore <= 75:
                Factor := 1.3;
            DifficultyScore <= 100:
                Factor := 1.5;
            else
                Factor := 2.0;
        end;

        IntEvents.OnAfterGetTransitTimeFactor(DifficultyLevel, Factor);
        exit(Factor);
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
        IntEvents: Codeunit IntegrationEvents;
        DangerMultiplier: Decimal;
        IsHandled: Boolean;
    begin
        DangerMultiplier := 1.0;
        IntEvents.OnBeforeGetLunarDangerMultiplier(RouteDate, DangerMultiplier, IsHandled);
        if IsHandled then
            exit(DangerMultiplier);

        SilvaraPhase := LunarEngine.CalculatePhase(RouteDate, "Moon Type"::Silvara);
        CoprusPhase := LunarEngine.CalculatePhase(RouteDate, "Moon Type"::Coprus);

        // Dual dark moon: both moons in New phase
        if (SilvaraPhase = "Cycle Phase"::New) and (CoprusPhase = "Cycle Phase"::New) then
            DangerMultiplier := 2.0
        else
            // Near conjunction: one New, other Waning Crescent or Waxing Crescent
            if (SilvaraPhase = "Cycle Phase"::New) or (CoprusPhase = "Cycle Phase"::New) then begin
                if (SilvaraPhase = "Cycle Phase"::"Waning Crescent") or
                   (CoprusPhase = "Cycle Phase"::"Waning Crescent") or
                   (SilvaraPhase = "Cycle Phase"::"Waxing Crescent") or
                   (CoprusPhase = "Cycle Phase"::"Waxing Crescent") then
                    DangerMultiplier := 1.5
                else
                    DangerMultiplier := 1.0;
            end else
                DangerMultiplier := 1.0;

        IntEvents.OnAfterGetLunarDangerMultiplier(RouteDate, DangerMultiplier);

        exit(DangerMultiplier);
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
