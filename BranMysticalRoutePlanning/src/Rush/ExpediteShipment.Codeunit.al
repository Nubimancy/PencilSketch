namespace Nubimancy.MysticalRoute.Rush;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Marks a shipment as rush delivery, applies the appropriate surcharge from the
/// RushPricingTier table, and records which optional safety-check steps were skipped.
/// All step-skipping is auditable via PTEOptionalSafetyChecksSkipped and PTEExpeditedDateTime.
/// </summary>
codeunit 50027 ExpediteShipment
{
    /// <summary>
    /// Expedites a shipment at the specified rush tier.
    /// Sets the Rush Delivery flag, calculates and stores the surcharge, and skips
    /// optional safety checks if the tier configuration permits it.
    /// </summary>
    procedure Expedite(ShipmentNo: Code[20]; TierCode: Enum RushPricingTierEnum)
    var
        ShipmentHeader: Record "Shipment Header";
        PricingTier: Record RushPricingTier;
        BaseCost: Decimal;
        SurchargeAmount: Decimal;
    begin
        ShipmentHeader.Get(ShipmentNo);

        // Validate the shipment is in a state that can be expedited
        if ShipmentHeader.ShipmentStatus = ShipmentHeader.ShipmentStatus::Completed then
            Error('Shipment %1 is already completed and cannot be expedited.', ShipmentNo);

        if ShipmentHeader.PTERushDelivery then
            Error('Shipment %1 has already been expedited at tier %2.',
                ShipmentNo, ShipmentHeader.PTERushPricingTierCode);

        // Read the rush pricing configuration for the requested tier
        if not PricingTier.Get(TierCode) then
            Error('Rush pricing tier %1 is not configured. Set it up in Rush Pricing Tiers.', TierCode);

        // Calculate the surcharge based on the total shipment cost
        // Base cost is read from the shipment; default to 0 if not yet calculated
        BaseCost := GetShipmentBaseCost(ShipmentHeader);
        SurchargeAmount := Round(BaseCost * PricingTier.SurchargePercent / 100, 0.01);

        // Apply rush delivery fields
        ShipmentHeader.PTERushDelivery := true;
        ShipmentHeader.PTERushPricingTierCode := TierCode;
        ShipmentHeader.PTERushSurchargeAmount := SurchargeAmount;
        ShipmentHeader.PTEExpeditedDateTime := CurrentDateTime();

        // Skip optional safety checks only when the tier configuration explicitly allows it
        if PricingTier.SkipOptionalSafetyChecks then begin
            ShipmentHeader.PTEOptionalSafetyChecksSkipped := true;
            // Audit trail: the skipped steps and timestamp are recorded on the shipment.
            // Individual step logic should check PTEOptionalSafetyChecksSkipped before enforcing.
        end;

        ShipmentHeader.Modify(true);
    end;

    /// <summary>
    /// Returns the base cost of the shipment before rush surcharges.
    /// Reads the TotalCost field if populated; otherwise returns 0.
    /// </summary>
    local procedure GetShipmentBaseCost(ShipmentHeader: Record "Shipment Header"): Decimal
    begin
        // TotalCost field from NimbusSupply ShipmentHeader; returns 0 if not yet calculated
        exit(ShipmentHeader.TotalCost);
    end;
}
