namespace Nubimancy.FighterProgression.SkillTranslation;

using Nubimancy.FighterProgression.FighterProfile;
using Rini.FighterProgression.Integration;

codeunit 54001 SkillTranslationEngine
{
    /// Analyzes arena compatibility for a fighter based on their skill profile.
    /// Returns a text description of strength/weakness for the target arena.
    procedure AnalyzeArenaCompatibility(FighterResourceNo: Code[20]; TargetArenaType: Text[50]): Text[250]
    var
        SkillAssessment: Record "Skill Assessment";
        TranslationRule: Record "Skill Translation Rule";
        IntEvents: Codeunit IntegrationEvents;
        StrongCount: Integer;
        WeakCount: Integer;
        ResultText: Text[250];
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAnalyzeArenaCompatibility(FighterResourceNo, TargetArenaType, IsHandled);
        if IsHandled then
            exit('');

        SkillAssessment.SetRange("Fighter Resource No.", FighterResourceNo);
        SkillAssessment.SetLoadFields("Skill Code");
        if SkillAssessment.FindSet() then
            repeat
                TranslationRule.SetRange("Source Skill Code", SkillAssessment."Skill Code");
                TranslationRule.SetRange("Target Arena Type", TargetArenaType);
                TranslationRule.SetLoadFields("Arena Compatibility");
                if TranslationRule.FindFirst() then
                    case TranslationRule."Arena Compatibility" of
                        TranslationRule."Arena Compatibility"::Strong:
                            StrongCount += 1;
                        TranslationRule."Arena Compatibility"::Weak:
                            WeakCount += 1;
                    end;
            until SkillAssessment.Next() = 0;

        if StrongCount > WeakCount then
            ResultText := 'Strong fit for ' + TargetArenaType
        else
            if StrongCount = WeakCount then
                ResultText := 'Moderate fit for ' + TargetArenaType
            else
                ResultText := 'Weak fit for ' + TargetArenaType;

        ResultText += StrSubstNo(' (%1 strengths, %2 weaknesses)', StrongCount, WeakCount);

        IntEvents.OnAfterAnalyzeArenaCompatibility(FighterResourceNo, TargetArenaType, ResultText);
        exit(ResultText);
    end;

    /// Returns skill gap analysis recommendations for a fighter in a target arena.
    procedure GetGapAnalysis(FighterResourceNo: Code[20]; TargetArenaType: Text[50]; var TempSkillAssessment: Record "Skill Assessment" temporary)
    var
        SkillAssessment: Record "Skill Assessment";
        TranslationRule: Record "Skill Translation Rule";
        EntryNo: Integer;
    begin
        TempSkillAssessment.Reset();
        TempSkillAssessment.DeleteAll();
        EntryNo := 0;

        SkillAssessment.SetRange("Fighter Resource No.", FighterResourceNo);
        SkillAssessment.SetLoadFields("Skill Code", "Skill Name", "Skill Level");
        if SkillAssessment.FindSet() then
            repeat
                TranslationRule.SetRange("Source Skill Code", SkillAssessment."Skill Code");
                TranslationRule.SetRange("Target Arena Type", TargetArenaType);
                TranslationRule.SetLoadFields("Arena Compatibility", "Gap Description", "Training Recommendation");
                if TranslationRule.FindFirst() then
                    if TranslationRule."Arena Compatibility" = TranslationRule."Arena Compatibility"::Weak then begin
                        EntryNo += 1;
                        TempSkillAssessment.Init();
                        TempSkillAssessment."Entry No." := EntryNo;
                        TempSkillAssessment."Fighter Resource No." := FighterResourceNo;
                        TempSkillAssessment."Skill Code" := SkillAssessment."Skill Code";
                        TempSkillAssessment."Skill Name" := SkillAssessment."Skill Name";
                        TempSkillAssessment."Skill Level" := SkillAssessment."Skill Level";
                        TempSkillAssessment."Gap Analysis Notes" := TranslationRule."Gap Description";
                        TempSkillAssessment."Training Recommendation" := TranslationRule."Training Recommendation";
                        TempSkillAssessment.Insert();
                    end;
            until SkillAssessment.Next() = 0;
    end;

    /// Determines the recommended skill level based on match count.
    /// Novice < 20 matches, Apprentice 20-50, Journeyman 50-100, Expert 100-200, Master > 200
    procedure GetRecommendedSkillLevel(MatchCount: Integer): Enum SkillLevel
    var
        IntEvents: Codeunit IntegrationEvents;
        RecommendedLevel: Enum SkillLevel;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeRecommendSkillLevel('', '', RecommendedLevel, IsHandled);
        if IsHandled then
            exit(RecommendedLevel);

        if MatchCount > 200 then
            RecommendedLevel := SkillLevel::Master
        else if MatchCount > 100 then
            RecommendedLevel := SkillLevel::Expert
        else if MatchCount > 50 then
            RecommendedLevel := SkillLevel::Journeyman
        else if MatchCount >= 20 then
            RecommendedLevel := SkillLevel::Apprentice
        else
            RecommendedLevel := SkillLevel::Novice;

        IntEvents.OnAfterRecommendSkillLevel('', '', RecommendedLevel);
        exit(RecommendedLevel);
    end;

    /// Checks if cross-cultural mentorship has a cultural style conflict.
    /// Returns true if the mentor and fighter have conflicting cultural traditions.
    procedure HasCulturalStyleConflict(FighterResourceNo: Code[20]; MentorResourceNo: Code[20]): Boolean
    var
        FighterResource: Record Resource;
        MentorResource: Record Resource;
    begin
        if not FighterResource.Get(FighterResourceNo) then
            exit(false);
        if not MentorResource.Get(MentorResourceNo) then
            exit(false);

        if (FighterResource."Cultural Tradition" <> '') and
           (MentorResource."Cultural Tradition" <> '') and
           (FighterResource."Cultural Tradition" <> MentorResource."Cultural Tradition")
        then
            exit(true);

        exit(false);
    end;
}
