namespace Nubimancy.CaravanFestival.Customs;

using Nubimancy.CaravanFestival.Compliance;
using Nubimancy.CoreFoundation.Hero;

/// <summary>
/// Computes customs processing time for a kingdom border crossing by reading the hero's
/// diplomatic status (HeroDiplomaticStatus table 80054) and applying a time multiplier
/// to the base processing hours derived from CulturalComplianceRule.
///
/// Multiplier schedule (applied to base processing hours):
///   FullAmbassador  → 0.10  (90 % reduction — near-instant diplomatic lane)
///   FriendlyAlly    → 0.25  (75 % reduction)
///   Neutral         → 0.50  (50 % reduction)
///   Recognised      → 0.75  (25 % reduction)
///   Tolerated       → 1.00  (no adjustment — standard queue)
///   Unrecognised    → 2.00  (double time — extra scrutiny)
///   Unknown / none  → 1.50  (elevated scrutiny, status not verified)
///
/// Exposes OnAfterComputeCustomsProcessingTime so other extensions can react to
/// clearance outcomes (e.g., to trigger notifications, update shipment ETAs, or
/// add diplomatic surcharges to RouteProfitability).
/// </summary>
codeunit 52042 CustomsProcessingEngine
{
    var
        HeroDeniedAccessErr: Label 'Hero %1 is not eligible to cross the %2 border. Diplomatic status "%3" does not meet the minimum access level.', Comment = '%1 = Hero Code, %2 = Kingdom Code, %3 = Status';
        NoDiplomaticStatusMsg: Label 'No diplomatic status found for hero %1 in kingdom %2. Elevated scrutiny will apply.', Comment = '%1 = Hero Code, %2 = Kingdom Code';

    // ================================================================================================
    // PUBLIC API
    // ================================================================================================

    /// <summary>
    /// Computes the adjusted customs processing time (in hours) for a hero crossing a
    /// kingdom border.  Looks up the diplomatic status, derives the multiplier, and
    /// applies it to the base processing hours from CulturalComplianceRule.
    ///
    /// Returns the adjusted processing hours (Decimal).
    /// Sets DiplomaticStatus to the found enum value (Unknown when no record exists).
    /// </summary>
    procedure ComputeProcessingHours(HeroCode: Code[20]; KingdomCode: Code[10]; BaseProcessingHours: Decimal; var DiplomaticStatus: Enum HeroDiplomaticStatusLevel): Decimal
    var
        Multiplier: Decimal;
        AdjustedHours: Decimal;
        IsHandled: Boolean;
    begin
        DiplomaticStatus := GetHeroDiplomaticStatus(HeroCode, KingdomCode);
        Multiplier := GetStatusMultiplier(DiplomaticStatus);
        AdjustedHours := BaseProcessingHours * Multiplier;

        OnAfterComputeCustomsProcessingTime(HeroCode, KingdomCode, DiplomaticStatus, BaseProcessingHours, Multiplier, AdjustedHours, IsHandled);

        exit(AdjustedHours);
    end;

    /// <summary>
    /// Evaluates whether a hero is eligible to cross a kingdom border.
    /// Unrecognised status is the only hard block at this stage; all other statuses,
    /// including Unknown, are allowed through (with elevated scrutiny hours).
    ///
    /// Raises an error if access is denied. Returns true when eligible.
    /// </summary>
    procedure EvaluateBorderAccessEligibility(HeroCode: Code[20]; KingdomCode: Code[10]): Boolean
    var
        DiplomaticStatus: Enum HeroDiplomaticStatusLevel;
    begin
        DiplomaticStatus := GetHeroDiplomaticStatus(HeroCode, KingdomCode);

        if DiplomaticStatus = DiplomaticStatus::Unrecognised then
            Error(HeroDeniedAccessErr, HeroCode, KingdomCode, Format(DiplomaticStatus));

        exit(true);
    end;

    /// <summary>
    /// Returns the time multiplier for a given diplomatic status level.
    /// Can be called independently when only the multiplier is needed.
    /// </summary>
    procedure GetStatusMultiplier(DiplomaticStatus: Enum HeroDiplomaticStatusLevel): Decimal
    begin
        case DiplomaticStatus of
            DiplomaticStatus::FullAmbassador:
                exit(0.10);
            DiplomaticStatus::FriendlyAlly:
                exit(0.25);
            DiplomaticStatus::Neutral:
                exit(0.50);
            DiplomaticStatus::Recognised:
                exit(0.75);
            DiplomaticStatus::Tolerated:
                exit(1.00);
            DiplomaticStatus::Unrecognised:
                exit(2.00);
            else
                // Unknown or future values: elevated scrutiny
                exit(1.50);
        end;
    end;

    /// <summary>
    /// Computes adjusted processing hours from a CulturalComplianceRule record and
    /// updates the Computed Processing Hours and Diplomatic Status Code fields added
    /// by CustomsClearanceStatusExt.  Persists the update when Modify is true.
    /// </summary>
    procedure ApplyDiplomaticStatusToRule(HeroCode: Code[20]; var ComplianceRule: Record "Cultural Compliance Rule"; Modify: Boolean)
    var
        DiplomaticStatus: Enum HeroDiplomaticStatusLevel;
        BaseHours: Decimal;
        AdjustedHours: Decimal;
    begin
        // Convert delay days to hours for computation (1 day = 8 working hours)
        BaseHours := ComplianceRule."Customs Delay Days" * 8;

        AdjustedHours := ComputeProcessingHours(HeroCode, ComplianceRule."Country/Region Code", BaseHours, DiplomaticStatus);

        ComplianceRule."Diplomatic Status Code" := Format(DiplomaticStatus);
        ComplianceRule."Computed Processing Hours" := AdjustedHours;

        if Modify then
            ComplianceRule.Modify(true);
    end;

    // ================================================================================================
    // PRIVATE HELPERS
    // ================================================================================================

    local procedure GetHeroDiplomaticStatus(HeroCode: Code[20]; KingdomCode: Code[10]): Enum HeroDiplomaticStatusLevel
    var
        HeroDiplomaticStatus: Record HeroDiplomaticStatus;
    begin
        if HeroCode = '' then
            exit(HeroDiplomaticStatus.Status::Unknown);

        if KingdomCode = '' then
            exit(HeroDiplomaticStatus.Status::Unknown);

        HeroDiplomaticStatus.SetLoadFields(Status, NeutralStatus);
        if not HeroDiplomaticStatus.Get(HeroCode, KingdomCode) then begin
            Session.LogMessage('0000GAP022-01', StrSubstNo(NoDiplomaticStatusMsg, HeroCode, KingdomCode),
                Verbosity::Normal, DataClassification::CustomerContent,
                TelemetryScope::ExtensionPublisher, 'Category', 'CustomsProcessingEngine');
            exit(HeroDiplomaticStatus.Status::Unknown);
        end;

        // If the hero holds formal neutral status recognised by this kingdom, promote to Neutral
        // regardless of the recorded enum value (mirrors the NeutralStatus semantic in HeroDiplomaticStatus)
        if HeroDiplomaticStatus.NeutralStatus and (HeroDiplomaticStatus.Status < HeroDiplomaticStatus.Status::Neutral) then
            exit(HeroDiplomaticStatus.Status::Neutral);

        exit(HeroDiplomaticStatus.Status);
    end;

    // ================================================================================================
    // INTEGRATION EVENTS
    // ================================================================================================

    /// <summary>
    /// Raised after computing the adjusted customs processing time.
    /// Subscribe to this event to react to clearance outcomes — e.g., update shipment ETAs,
    /// post diplomatic surcharges to RouteProfitability, or send notifications.
    ///
    /// Parameters:
    ///   HeroCode              — The hero crossing the border
    ///   KingdomCode           — The kingdom being entered
    ///   DiplomaticStatus      — The resolved diplomatic status level
    ///   BaseProcessingHours   — Unadjusted hours derived from CulturalComplianceRule delay days
    ///   StatusMultiplier      — The multiplier applied (e.g. 0.25 for FriendlyAlly)
    ///   AdjustedProcessingHours — Final computed hours after multiplier
    ///   IsHandled             — Set to true to suppress default post-processing
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterComputeCustomsProcessingTime(HeroCode: Code[20]; KingdomCode: Code[10]; DiplomaticStatus: Enum HeroDiplomaticStatusLevel; BaseProcessingHours: Decimal; StatusMultiplier: Decimal; var AdjustedProcessingHours: Decimal; var IsHandled: Boolean)
    begin
    end;
}
