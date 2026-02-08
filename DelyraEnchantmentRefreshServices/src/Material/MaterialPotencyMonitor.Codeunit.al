namespace Nubimancy.EnchantRefresh.Material;

using Nubimancy.EnchantRefresh.CoreModel;
using Delyra.EnchantmentRefresh;

codeunit 60030 MaterialPotencyMonitor
{
    var
        InsufficientQuantityAvailableMsg: Label 'Insufficient quantity available. Available: %1, Requested: %2.', Comment = '%1 = Available Quantity, %2 = Requested Quantity';
        CannotReserveExpiredMaterialMsg: Label 'Cannot reserve expired material %1.', Comment = '%1 = Item No.';
        NearExpiryAlertMsg: Label 'Alert: %1 (Lot %2) potency = Near Expiry, use within %3 days or waste.', Comment = '%1 = Item No., %2 = Lot No., %3 = Days to Expiry';
        ExpiredAlertMsg: Label 'Alert: %1 (Lot %2) has expired. Material should be disposed of properly.', Comment = '%1 = Item No., %2 = Lot No.';

    /// Runs the daily potency check across all material records.
    /// Updates potency status and generates alerts for near-expiry and expired materials.
    procedure RunDailyPotencyCheck()
    var
        PotencyRecord: Record "Material Potency Record";
    begin
        PotencyRecord.SetFilter("Potency Status", '<>%1', "Potency Status"::Expired);
        if PotencyRecord.FindSet() then
            repeat
                UpdatePotencyStatus(PotencyRecord);
            until PotencyRecord.Next() = 0;
    end;

    /// Updates the potency status for a single material record based on current date.
    procedure UpdatePotencyStatus(var PotencyRecord: Record "Material Potency Record")
    var
        IntEvents: Codeunit IntegrationEvents;
        DaysToExpiry: Integer;
        NewStatus: Enum "Potency Status";
        PotencyPct: Decimal;
        IsHandled: Boolean;
        IsExpired: Boolean;
    begin
        if PotencyRecord."Expiry Date" = 0D then
            exit;

        DaysToExpiry := PotencyRecord."Expiry Date" - Today();

        // Check for material potency via events
        PotencyPct := 0;
        IntEvents.OnBeforeCheckMaterialPotency(PotencyRecord."Item No.", PotencyRecord."Lot No.", PotencyPct, IsHandled);
        if IsHandled then
            PotencyRecord."Current Potency Pct" := PotencyPct;

        if DaysToExpiry < 0 then
            NewStatus := "Potency Status"::Expired
        else if DaysToExpiry <= 5 then
            NewStatus := "Potency Status"::NearExpiry
        else if DaysToExpiry <= 15 then
            NewStatus := "Potency Status"::Declining
        else if DaysToExpiry <= 30 then
            NewStatus := "Potency Status"::Good
        else
            NewStatus := "Potency Status"::Fresh;

        // Update current potency percentage based on decay
        if PotencyRecord."Daily Decay Rate Pct" > 0 then
            UpdateCurrentPotencyPct(PotencyRecord);

        // Validate expiration via events
        IsExpired := (DaysToExpiry < 0);
        IntEvents.OnBeforeValidateExpiration(PotencyRecord."Item No.", PotencyRecord."Expiry Date", IsExpired, IsHandled);
        if IsHandled and IsExpired then
            NewStatus := "Potency Status"::Expired;

        if PotencyRecord."Potency Status" <> NewStatus then begin
            PotencyRecord."Potency Status" := NewStatus;
            PotencyRecord.Modify(true);

            // Generate alerts for critical statuses
            if NewStatus = "Potency Status"::NearExpiry then begin
                GenerateNearExpiryAlert(PotencyRecord);
                IntEvents.OnMaterialExpirationWarning(PotencyRecord."Item No.", PotencyRecord."Lot No.",
                    PotencyRecord."Expiry Date", DaysToExpiry);
            end;
            if NewStatus = "Potency Status"::Expired then
                GenerateExpiredAlert(PotencyRecord);
        end;

        if IsHandled then
            IntEvents.OnAfterCheckMaterialPotency(PotencyRecord."Item No.", PotencyRecord."Lot No.", PotencyPct);
    end;

    /// Calculates and updates the current potency percentage based on decay rate.
    local procedure UpdateCurrentPotencyPct(var PotencyRecord: Record "Material Potency Record")
    var
        DaysSinceHarvest: Integer;
        Potency: Decimal;
    begin
        if PotencyRecord."Harvest Date" = 0D then
            exit;

        DaysSinceHarvest := Today() - PotencyRecord."Harvest Date";
        if DaysSinceHarvest < 0 then
            DaysSinceHarvest := 0;

        Potency := 100 - (DaysSinceHarvest * PotencyRecord."Daily Decay Rate Pct");
        if Potency < 0 then
            Potency := 0;
        if Potency > 100 then
            Potency := 100;

        PotencyRecord."Current Potency Pct" := Round(Potency, 0.01);
    end;

    /// Reserves material quantity for a scheduled refresh commitment.
    procedure ReserveMaterial(var PotencyRecord: Record "Material Potency Record"; Quantity: Decimal): Boolean
    var
        AvailableQty: Decimal;
    begin
        AvailableQty := PotencyRecord."Quantity on Hand" - PotencyRecord."Quantity Reserved";
        if AvailableQty < Quantity then begin
            Message(InsufficientQuantityAvailableMsg, AvailableQty, Quantity);
            exit(false);
        end;

        if PotencyRecord."Potency Status" = "Potency Status"::Expired then begin
            Message(CannotReserveExpiredMaterialMsg, PotencyRecord."Item No.");
            exit(false);
        end;

        PotencyRecord."Quantity Reserved" += Quantity;
        PotencyRecord.Modify(true);
        exit(true);
    end;

    /// Checks if a substitution is available when the primary material is unavailable.
    procedure CheckSubstitution(PotencyRecord: Record "Material Potency Record"; var SubstitutionItemNo: Code[20]; var QualityImpact: Text[100]): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
        RequiredPotencyPct: Decimal;
    begin
        RequiredPotencyPct := 80; // Default minimum potency requirement

        IntEvents.OnBeforeSuggestSubstitute(PotencyRecord."Item No.", RequiredPotencyPct, SubstitutionItemNo, IsHandled);
        if IsHandled then
            exit(SubstitutionItemNo <> '');

        if PotencyRecord."Substitution Item No." = '' then
            exit(false);

        SubstitutionItemNo := PotencyRecord."Substitution Item No.";
        QualityImpact := PotencyRecord."Substitution Quality Impact";
        exit(true);
    end;

    /// Checks for materials sourced from Weltina's Haven and verifies ethical sourcing.
    procedure VerifyEthicalSourcing(ItemNo: Code[20]): Boolean
    var
        Provenance: Record "Material Provenance";
    begin
        Provenance.SetRange("Item No.", ItemNo);
        Provenance.SetRange("Ethically Sourced", true);
        exit(not Provenance.IsEmpty());
    end;

    local procedure GenerateNearExpiryAlert(PotencyRecord: Record "Material Potency Record")
    begin
        Message(NearExpiryAlertMsg,
            PotencyRecord."Item No.", PotencyRecord."Lot No.",
            PotencyRecord."Expiry Date" - Today());
    end;

    local procedure GenerateExpiredAlert(PotencyRecord: Record "Material Potency Record")
    begin
        Message(ExpiredAlertMsg,
            PotencyRecord."Item No.", PotencyRecord."Lot No.");
    end;
}
