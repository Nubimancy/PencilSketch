namespace Nubimancy.FighterProgression.Mentorship;

using Nubimancy.FighterProgression.FighterProfile;
using Nubimancy.FighterProgression.SkillTranslation;

codeunit 54002 "Mentorship Matching Algorithm"
{
    /// Calculates a matching score between a potential mentor and mentee.
    /// Considers combat style, specialization, personality alignment, and career goals.
    /// Returns a percentage score (0-100).
    procedure CalculateMatchingScore(MentorResourceNo: Code[20]; MenteeResourceNo: Code[20]): Decimal
    var
        MentorResource: Record Resource;
        MenteeResource: Record Resource;
        Score: Decimal;
    begin
        if not MentorResource.Get(MentorResourceNo) then
            exit(0);
        if not MenteeResource.Get(MenteeResourceNo) then
            exit(0);

        // Combat style match (40% weight)
        if MentorResource."Fighting Style" = MenteeResource."Fighting Style" then
            Score += 40
        else
            if MentorResource."Cultural Tradition" = MenteeResource."Cultural Tradition" then
                Score += 25;

        // Skill level appropriateness (30% weight) - Mentor should be Expert or Master
        case MentorResource."Overall Skill Level" of
            "Skill Level"::Master:
                Score += 30;
            "Skill Level"::Expert:
                Score += 25;
            "Skill Level"::Journeyman:
                Score += 15;
        end;

        // Mentorship experience (15% weight) - Check if mentor has prior mentees
        Score += CalculateMentorExperienceScore(MentorResourceNo) * 0.15;

        // Career stage appropriateness (15% weight) - Mentor should be Veteran or higher
        case MentorResource."Career Stage" of
            "Career Stage"::Veteran, "Career Stage"::Transitioning, "Career Stage"::Retired:
                Score += 15;
            "Career Stage"::Active:
                Score += 8;
        end;

        if Score > 100 then
            Score := 100;

        exit(Score);
    end;

    /// Calculates mentor experience score based on prior mentorship assignments.
    local procedure CalculateMentorExperienceScore(MentorResourceNo: Code[20]): Decimal
    var
        MentorshipAssignment: Record "Mentorship Assignment";
        CompletedCount: Integer;
    begin
        MentorshipAssignment.SetRange("Mentor Resource No.", MentorResourceNo);
        MentorshipAssignment.SetRange("Is Active", false);
        CompletedCount := MentorshipAssignment.Count();

        if CompletedCount >= 5 then
            exit(100);
        if CompletedCount >= 3 then
            exit(75);
        if CompletedCount >= 1 then
            exit(50);
        exit(0);
    end;

    /// Calculates the mentorship effectiveness score.
    /// Formula: (Mentee Advancement Rate / Peer Average Advancement) x 100
    procedure CalculateEffectiveness(var MentorshipAssignment: Record "Mentorship Assignment")
    begin
        if MentorshipAssignment."Mentee Start Rank" > 0 then
            MentorshipAssignment."Advancement Rate" :=
                MentorshipAssignment."Mentee Start Rank" - MentorshipAssignment."Mentee Current Rank";

        if MentorshipAssignment."Peer Average Advancement" > 0 then
            MentorshipAssignment."Effectiveness Score %" :=
                (MentorshipAssignment."Advancement Rate" / MentorshipAssignment."Peer Average Advancement") * 100
        else
            MentorshipAssignment."Effectiveness Score %" := 0;
    end;

    /// Checks for cultural style conflict between mentor and mentee and returns a warning message.
    procedure CheckCulturalStyleConflict(MentorResourceNo: Code[20]; MenteeResourceNo: Code[20]): Text[250]
    var
        SkillEngine: Codeunit "Skill Translation Engine";
    begin
        if SkillEngine.HasCulturalStyleConflict(MenteeResourceNo, MentorResourceNo) then
            exit('Cultural style mismatch detected. Consider a same-tradition mentor to preserve cultural fighting heritage, or explicitly choose cross-cultural training for versatility.');
        exit('');
    end;

    /// Flags a mentor as high effectiveness based on historical performance.
    procedure IsHighEffectivenessMentor(MentorResourceNo: Code[20]): Boolean
    var
        MentorshipAssignment: Record "Mentorship Assignment";
        TotalEffectiveness: Decimal;
        Count: Integer;
    begin
        MentorshipAssignment.SetRange("Mentor Resource No.", MentorResourceNo);
        MentorshipAssignment.SetRange("Is Active", false);
        MentorshipAssignment.SetFilter("Effectiveness Score %", '>0');
        MentorshipAssignment.SetLoadFields("Effectiveness Score %");
        if MentorshipAssignment.FindSet() then
            repeat
                TotalEffectiveness += MentorshipAssignment."Effectiveness Score %";
                Count += 1;
            until MentorshipAssignment.Next() = 0;

        if Count > 0 then
            exit((TotalEffectiveness / Count) >= 200); // 2x peer average

        exit(false);
    end;
}
