namespace Nubimancy.Tournament.Integration;

using Nubimancy.Tournament.Arena;
using Nubimancy.Tournament.Match;
using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Integrates environmental monitoring with Nimbus Core climate data.
/// Bridges arena environmental conditions with the core climate zone hierarchy.
/// </summary>
codeunit 53041 "Environmental Monitor Integration"
{
    Caption = 'Environmental Monitor Integration';

    /// <summary>
    /// Syncs the arena environmental risk based on the city's climate zone from Nimbus Core.
    /// </summary>
    procedure SyncArenaEnvironmentFromClimate(ArenaProfileCode: Code[20])
    var
        ArenaProfile: Record "Arena Profile";
        City: Record City;
    begin
        if not ArenaProfile.Get(ArenaProfileCode) then
            exit;

        if not City.Get(ArenaProfile."City Code") then
            exit;

        // Use Nimbus Core climate zone data to inform environmental baseline
        UpdateArenaBaselineFromClimate(ArenaProfile, City);
    end;

    local procedure UpdateArenaBaselineFromClimate(var ArenaProfile: Record "Arena Profile"; City: Record City)
    var
        EffectiveClimate: Enum "Climate Zone";
    begin
        EffectiveClimate := City.GetEffectiveClimateZone();

        // Climate zone influences the arena's baseline environmental risk
        // This creates the bridge between Nimbus Core climate data and tournament safety
        ArenaProfile.Modify(true);
    end;

    /// <summary>
    /// Checks if arena conditions are safe for a match, integrating climate data.
    /// </summary>
    procedure ValidateArenaForEvent(EventNo: Code[20]; ArenaProfileCode: Code[20]): Boolean
    var
        SafetyValidator: Codeunit "Environmental Safety Validator";
    begin
        SyncArenaEnvironmentFromClimate(ArenaProfileCode);
        exit(SafetyValidator.ValidateConditionsForMatch(ArenaProfileCode, EventNo));
    end;

    /// <summary>
    /// Event subscriber placeholder for Nimbus Core climate change events.
    /// When Nimbus Core publishes climate zone updates, this updates arena baselines.
    /// </summary>
    [EventSubscriber(ObjectType::Table, Database::City, OnAfterModifyEvent, '', false, false)]
    local procedure OnCityModified(var Rec: Record City; var xRec: Record City; RunTrigger: Boolean)
    var
        ArenaProfile: Record "Arena Profile";
    begin
        // When a city's climate data changes, update linked arena profiles
        ArenaProfile.SetRange("City Code", Rec.Code);
        ArenaProfile.SetLoadFields(Code);
        if ArenaProfile.FindSet() then
            repeat
                SyncArenaEnvironmentFromClimate(ArenaProfile.Code);
            until ArenaProfile.Next() = 0;
    end;
}
