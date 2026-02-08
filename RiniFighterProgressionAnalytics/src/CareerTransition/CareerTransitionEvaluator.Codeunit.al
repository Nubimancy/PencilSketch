namespace Nubimancy.FighterProgression.CareerTransition;

using Nubimancy.FighterProgression.FighterProfile;
using Nubimancy.FighterProgression.HealthInjury;
using Nubimancy.FighterProgression.PerformanceAnalytics;
using Rini.FighterProgression.Integration;

codeunit 54003 CareerTransitionEvaluator
{
    /// Evaluates a fighter's readiness for career transition.
    /// Weighted factors: Age (25%), Injury History (25%), Performance Trend (25%), Skills (25%)
    /// Returns a readiness score 0-100 where higher = more ready to transition.
    procedure EvaluateReadiness(FighterResourceNo: Code[20]; var TransitionPlan: Record "Career Transition Plan")
    var
        Resource: Record Resource;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeEvaluateReadiness(FighterResourceNo, IsHandled);
        if IsHandled then
            exit;

        if not Resource.Get(FighterResourceNo) then
            exit;

        TransitionPlan."Fighter Resource No." := FighterResourceNo;
        TransitionPlan."Fighter Name" := Resource.Name;
        TransitionPlan."Current Career Stage" := Resource."Career Stage";
        TransitionPlan."Evaluation Date" := Today();

        TransitionPlan."Age Factor" := CalculateAgeFactor(Resource);
        TransitionPlan."Injury Factor" := CalculateInjuryFactor(FighterResourceNo);
        TransitionPlan."Performance Factor" := CalculatePerformanceFactor(FighterResourceNo);
        TransitionPlan."Skills Factor" := CalculateSkillsFactor(Resource);

        TransitionPlan."Readiness Score" :=
            (TransitionPlan."Age Factor" * 0.25) +
            (TransitionPlan."Injury Factor" * 0.25) +
            (TransitionPlan."Performance Factor" * 0.25) +
            (TransitionPlan."Skills Factor" * 0.25);

        DetermineRecommendation(TransitionPlan);

        IntEvents.OnAfterEvaluateReadiness(TransitionPlan, TransitionPlan."Readiness Score");
    end;

    /// Age factor: fighters over 40 have higher transition readiness.
    local procedure CalculateAgeFactor(Resource: Record Resource): Decimal
    var
        CareerYears: Integer;
    begin
        if Resource."Career Start Date" = 0D then
            exit(0);

        CareerYears := Date2DMY(Today(), 3) - Date2DMY(Resource."Career Start Date", 3);

        if CareerYears >= 20 then
            exit(100);
        if CareerYears >= 15 then
            exit(80);
        if CareerYears >= 10 then
            exit(50);
        if CareerYears >= 5 then
            exit(25);
        exit(0);
    end;

    /// Injury factor: more serious injuries = higher transition readiness.
    local procedure CalculateInjuryFactor(FighterResourceNo: Code[20]): Decimal
    var
        InjuryRecord: Record "Injury Record";
        SeriousCount: Integer;
    begin
        InjuryRecord.SetRange("Fighter Resource No.", FighterResourceNo);
        InjuryRecord.SetFilter(Severity, '%1|%2', InjuryRecord.Severity::Serious, InjuryRecord.Severity::Critical);
        SeriousCount := InjuryRecord.Count();

        if SeriousCount >= 8 then
            exit(100);
        if SeriousCount >= 5 then
            exit(75);
        if SeriousCount >= 3 then
            exit(50);
        if SeriousCount >= 1 then
            exit(25);
        exit(0);
    end;

    /// Performance factor: declining performance = higher transition readiness.
    local procedure CalculatePerformanceFactor(FighterResourceNo: Code[20]): Decimal
    var
        PerformanceMetric: Record "Performance Metric";
        RecentAvg: Decimal;
        OlderAvg: Decimal;
        RecentCount: Integer;
        OlderCount: Integer;
    begin
        // Recent performance (last 12 months)
        PerformanceMetric.SetRange("Fighter Resource No.", FighterResourceNo);
        PerformanceMetric.SetFilter("Match Date", '%1..%2', CalcDate('<-12M>', Today()), Today());
        PerformanceMetric.SetLoadFields("Normalized Score");
        if PerformanceMetric.FindSet() then
            repeat
                RecentAvg += PerformanceMetric."Normalized Score";
                RecentCount += 1;
            until PerformanceMetric.Next() = 0;

        // Older performance (12-24 months ago)
        PerformanceMetric.SetFilter("Match Date", '%1..%2', CalcDate('<-24M>', Today()), CalcDate('<-12M>', Today()));
        PerformanceMetric.SetLoadFields("Normalized Score");
        if PerformanceMetric.FindSet() then
            repeat
                OlderAvg += PerformanceMetric."Normalized Score";
                OlderCount += 1;
            until PerformanceMetric.Next() = 0;

        if (RecentCount = 0) or (OlderCount = 0) then
            exit(50); // insufficient data

        RecentAvg := RecentAvg / RecentCount;
        OlderAvg := OlderAvg / OlderCount;

        // Declining performance increases readiness
        if RecentAvg < OlderAvg * 0.7 then
            exit(100); // significant decline
        if RecentAvg < OlderAvg * 0.85 then
            exit(75);
        if RecentAvg < OlderAvg then
            exit(50);
        exit(0); // improving or stable
    end;

    /// Skills factor: higher transferable skills = higher readiness for transition.
    local procedure CalculateSkillsFactor(Resource: Record Resource): Decimal
    begin
        case Resource."Overall Skill Level" of
            "Skill Level"::Master:
                exit(100);
            "Skill Level"::Expert:
                exit(75);
            "Skill Level"::Journeyman:
                exit(50);
            "Skill Level"::Apprentice:
                exit(25);
            else
                exit(0);
        end;
    end;

    /// Determines the transition recommendation based on readiness score and skills.
    local procedure DetermineRecommendation(var TransitionPlan: Record "Career Transition Plan")
    var
        Resource: Record Resource;
        IntEvents: Codeunit IntegrationEvents;
        Recommendation: Text;
        IsHandled: Boolean;
    begin
        if not Resource.Get(TransitionPlan."Fighter Resource No.") then
            exit;

        IntEvents.OnBeforeDetermineRecommendation(TransitionPlan."Fighter Resource No.", TransitionPlan."Readiness Score", Recommendation, IsHandled);
        if IsHandled then begin
            TransitionPlan."Transition Recommendation" := Recommendation;
            exit;
        end;

        if TransitionPlan."Readiness Score" >= 75 then begin
            TransitionPlan."Recommended Career Stage" := "Career Stage"::Transitioning;

            case Resource."Overall Skill Level" of
                "Skill Level"::Master, "Skill Level"::Expert:
                    if Resource."Is Mentor" then
                        TransitionPlan."Transition Recommendation" := 'Consider transitioning to Trainer role (high skill level + mentorship experience).'
                    else
                        TransitionPlan."Transition Recommendation" := 'Consider transitioning to Trainer role (Master/Expert skill level) or Guard role (combat experience).';
                else
                    TransitionPlan."Transition Recommendation" := 'Consider Guard role (combat experience and endurance) or Arena Staff position.';
            end;
        end else
            if TransitionPlan."Readiness Score" >= 50 then begin
                TransitionPlan."Recommended Career Stage" := "Career Stage"::Veteran;
                TransitionPlan."Transition Recommendation" := 'Transition not yet recommended. Continue competing as Veteran with monitoring.';
            end else begin
                TransitionPlan."Recommended Career Stage" := Resource."Career Stage";
                TransitionPlan."Transition Recommendation" := 'Continue in current career stage. Readiness score below threshold.';
            end;

        IntEvents.OnAfterDetermineRecommendation(TransitionPlan."Fighter Resource No.", TransitionPlan."Readiness Score", TransitionPlan."Transition Recommendation");
    end;
}
