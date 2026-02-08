namespace Nubimancy.CreatureCare.Tracking;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

codeunit 56000 CreatureLifecycleEngine
{
    /// <summary>
    /// Manages lifecycle stage transitions for creatures based on species-specific timelines.
    /// Runs daily to check if creatures need stage advancement and triggers care requirement updates.
    /// </summary>

    procedure RunDailyLifecycleCheck()
    var
        Resource: Record Resource;
        SpeciesProfile: Record "Species Profile";
        LifecycleStageDef: Record "Lifecycle Stage Definition";
        CreatureAgeYears: Decimal;
    begin
        Resource.SetFilter("Species Code", '<>%1', '');
        if Resource.FindSet() then
            repeat
                if Resource."Date of Birth" <> 0D then begin
                    CreatureAgeYears := (Today() - Resource."Date of Birth") / 365.25;
                    if SpeciesProfile.Get(Resource."Species Code") then
                        CheckStageTransition(Resource, CreatureAgeYears);
                end;
            until Resource.Next() = 0;
    end;

    local procedure CheckStageTransition(var Resource: Record Resource; CreatureAgeYears: Decimal)
    var
        LifecycleStageDef: Record "Lifecycle Stage Definition";
        NewStage: Enum "Lifecycle Stage";
        OldStage: Enum "Lifecycle Stage";
        StageChanged: Boolean;
    begin
        LifecycleStageDef.SetRange("Species Code", Resource."Species Code");
        LifecycleStageDef.SetLoadFields("Min. Age (Years)", "Max. Age (Years)", "Lifecycle Stage");
        if LifecycleStageDef.FindSet() then
            repeat
                if (CreatureAgeYears >= LifecycleStageDef."Min. Age (Years)") and
                   (CreatureAgeYears <= LifecycleStageDef."Max. Age (Years)") then begin
                    NewStage := LifecycleStageDef."Lifecycle Stage";
                    if NewStage <> Resource."Lifecycle Stage" then begin
                        StageChanged := true;
                        OldStage := Resource."Lifecycle Stage";
                        Resource."Lifecycle Stage" := NewStage;
                        Resource.Modify(true);
                        OnLifecycleStageTransition(Resource, OldStage, NewStage);
                    end;
                end;
            until LifecycleStageDef.Next() = 0;
    end;

    procedure GetCreatureAgeYears(Resource: Record Resource): Decimal
    begin
        if Resource."Date of Birth" = 0D then
            exit(0);
        exit((Today() - Resource."Date of Birth") / 365.25);
    end;

    procedure IsBreedingEligibleByAge(Resource: Record Resource): Boolean
    var
        SpeciesProfile: Record "Species Profile";
        CreatureAgeYears: Decimal;
    begin
        if not SpeciesProfile.Get(Resource."Species Code") then
            exit(false);
        CreatureAgeYears := GetCreatureAgeYears(Resource);
        exit(CreatureAgeYears >= SpeciesProfile."Breeding Min. Age (Years)");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLifecycleStageTransition(var Resource: Record Resource; OldStage: Enum "Lifecycle Stage"; NewStage: Enum "Lifecycle Stage")
    begin
    end;
}
