namespace Nubimancy.FighterProgression.CareerTransition;

using Nubimancy.FighterProgression.FighterProfile;
using Nubimancy.FighterProgression.SkillTranslation;
using Rini.FighterProgression.Integration;

codeunit 54004 PlacementMatchingEngine
{
    /// Calculates a match score between a fighter and a placement opportunity.
    /// Guard roles weight: Endurance + Perception + Combat.
    /// Trainer roles weight: Skill Level + Teaching + Mentorship experience.
    /// Returns a percentage score (0-100).
    procedure CalculateMatchScore(FighterResourceNo: Code[20]; var PlacementOpportunity: Record "Placement Opportunity"): Decimal
    var
        IntEvents: Codeunit IntegrationEvents;
        Score: Decimal;
        MatchScore: Decimal;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCalculatePlacementMatch(FighterResourceNo, PlacementOpportunity."Entry No.", MatchScore, IsHandled);
        if IsHandled then
            exit(MatchScore);

        case PlacementOpportunity."Role Type" of
            PlacementOpportunity."Role Type"::Guard:
                Score := CalculateGuardMatchScore(FighterResourceNo, PlacementOpportunity);
            PlacementOpportunity."Role Type"::Trainer:
                Score := CalculateTrainerMatchScore(FighterResourceNo, PlacementOpportunity);
            else
                Score := CalculateGeneralMatchScore(FighterResourceNo, PlacementOpportunity);
        end;

        if Score > 100 then
            Score := 100;

        IntEvents.OnAfterCalculatePlacementMatch(FighterResourceNo, PlacementOpportunity."Entry No.", Score);
        exit(Score);
    end;

    /// Guard role matching: Endurance (35%) + Combat (35%) + Perception (30%)
    local procedure CalculateGuardMatchScore(FighterResourceNo: Code[20]; PlacementOpportunity: Record "Placement Opportunity"): Decimal
    var
        EnduranceScore: Decimal;
        CombatScore: Decimal;
        PerceptionScore: Decimal;
    begin
        EnduranceScore := GetSkillMatchScore(FighterResourceNo, 'ENDURANCE', PlacementOpportunity."Required Skill: Endurance");
        CombatScore := GetSkillMatchScore(FighterResourceNo, 'COMBAT', PlacementOpportunity."Required Skill: Combat");
        PerceptionScore := GetSkillMatchScore(FighterResourceNo, 'PERCEPTION', PlacementOpportunity."Required Skill: Perception");

        exit((EnduranceScore * 0.35) + (CombatScore * 0.35) + (PerceptionScore * 0.30));
    end;

    /// Trainer role matching: Overall Skill (40%) + Teaching (30%) + Leadership (30%)
    local procedure CalculateTrainerMatchScore(FighterResourceNo: Code[20]; PlacementOpportunity: Record "Placement Opportunity"): Decimal
    var
        Resource: Record Resource;
        SkillScore: Decimal;
        TeachingScore: Decimal;
        LeadershipScore: Decimal;
    begin
        if Resource.Get(FighterResourceNo) then
            SkillScore := SkillLevelToScore(Resource."Overall Skill Level");

        TeachingScore := GetSkillMatchScore(FighterResourceNo, 'TEACHING', PlacementOpportunity."Required Skill: Teaching");
        LeadershipScore := GetSkillMatchScore(FighterResourceNo, 'LEADERSHIP', PlacementOpportunity."Required Skill: Leadership");

        exit((SkillScore * 0.40) + (TeachingScore * 0.30) + (LeadershipScore * 0.30));
    end;

    /// General role matching: average of all available skills.
    local procedure CalculateGeneralMatchScore(FighterResourceNo: Code[20]; PlacementOpportunity: Record "Placement Opportunity"): Decimal
    var
        TotalScore: Decimal;
        Count: Integer;
    begin
        TotalScore += GetSkillMatchScore(FighterResourceNo, 'ENDURANCE', PlacementOpportunity."Required Skill: Endurance");
        TotalScore += GetSkillMatchScore(FighterResourceNo, 'COMBAT', PlacementOpportunity."Required Skill: Combat");
        TotalScore += GetSkillMatchScore(FighterResourceNo, 'PERCEPTION', PlacementOpportunity."Required Skill: Perception");
        TotalScore += GetSkillMatchScore(FighterResourceNo, 'LEADERSHIP', PlacementOpportunity."Required Skill: Leadership");
        Count := 4;

        exit(TotalScore / Count);
    end;

    /// Matches a fighter's skill assessment against the required level.
    local procedure GetSkillMatchScore(FighterResourceNo: Code[20]; SkillCode: Code[20]; RequiredLevel: Enum "Skill Level"): Decimal
    var
        SkillAssessment: Record "Skill Assessment";
        FighterLevel: Enum "Skill Level";
    begin
        SkillAssessment.SetRange("Fighter Resource No.", FighterResourceNo);
        SkillAssessment.SetRange("Skill Code", SkillCode);
        if SkillAssessment.FindFirst() then
            FighterLevel := SkillAssessment."Skill Level"
        else
            FighterLevel := "Skill Level"::Novice;

        exit(CalculateLevelMatchScore(FighterLevel, RequiredLevel));
    end;

    /// Converts a skill level comparison to a score.
    local procedure CalculateLevelMatchScore(FighterLevel: Enum "Skill Level"; RequiredLevel: Enum "Skill Level"): Decimal
    var
        FighterScore: Decimal;
        RequiredScore: Decimal;
    begin
        FighterScore := SkillLevelToScore(FighterLevel);
        RequiredScore := SkillLevelToScore(RequiredLevel);

        if RequiredScore = 0 then
            exit(100); // no requirement

        if FighterScore >= RequiredScore then
            exit(100); // meets or exceeds
        exit((FighterScore / RequiredScore) * 100);
    end;

    /// Converts skill level enum to numeric score.
    local procedure SkillLevelToScore(Level: Enum "Skill Level"): Decimal
    begin
        case Level of
            "Skill Level"::Master:
                exit(100);
            "Skill Level"::Expert:
                exit(80);
            "Skill Level"::Journeyman:
                exit(60);
            "Skill Level"::Apprentice:
                exit(40);
            "Skill Level"::Novice:
                exit(20);
            else
                exit(0);
        end;
    end;

    /// Finds and ranks all open opportunities for a given fighter.
    procedure FindMatchingOpportunities(FighterResourceNo: Code[20]; var TempPlacementOpportunity: Record "Placement Opportunity" temporary)
    var
        PlacementOpportunity: Record "Placement Opportunity";
        MatchScore: Decimal;
    begin
        TempPlacementOpportunity.Reset();
        TempPlacementOpportunity.DeleteAll();

        PlacementOpportunity.SetRange("Is Open", true);
        if PlacementOpportunity.FindSet() then
            repeat
                MatchScore := CalculateMatchScore(FighterResourceNo, PlacementOpportunity);
                if MatchScore >= 50 then begin
                    TempPlacementOpportunity := PlacementOpportunity;
                    TempPlacementOpportunity."Compensation Per Month" := MatchScore; // Reuse field for temp sorting
                    TempPlacementOpportunity.Insert();
                end;
            until PlacementOpportunity.Next() = 0;
    end;
}
