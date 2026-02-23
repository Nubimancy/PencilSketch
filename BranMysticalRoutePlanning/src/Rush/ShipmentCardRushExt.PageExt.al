namespace Nubimancy.MysticalRoute.Rush;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends the NimbusSupply ShipmentCard with rush delivery controls.
/// Displays the PTERushDelivery, PTERushPricingTierCode, surcharge, safety-skip flag,
/// and expedited timestamp from ShipmentHeaderRushExt. Provides the Expedite Shipment
/// action that calls ExpediteShipment.Expedite() with the user-selected tier.
/// </summary>
pageextension 50038 ShipmentCardRushExt extends ShipmentCard
{
    layout
    {
        addlast(Content)
        {
            group(RushDelivery)
            {
                Caption = 'Rush Delivery';

                field(PTERushDelivery; Rec.PTERushDelivery)
                {
                    ApplicationArea = All;
                }
                field(PTERushPricingTierCode; Rec.PTERushPricingTierCode)
                {
                    ApplicationArea = All;
                    Editable = not Rec.PTERushDelivery;
                }
                field(PTERushSurchargeAmount; Rec.PTERushSurchargeAmount)
                {
                    ApplicationArea = All;
                }
                field(PTEOptionalSafetyChecksSkipped; Rec.PTEOptionalSafetyChecksSkipped)
                {
                    ApplicationArea = All;
                }
                field(PTEExpeditedDateTime; Rec.PTEExpeditedDateTime)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action(ExpediteShipment)
            {
                ApplicationArea = All;
                Caption = 'Expedite Shipment';
                Image = Delivery;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Enabled = not Rec.PTERushDelivery;
                ToolTip = 'Marks this shipment as rush delivery, applies the surcharge for the selected pricing tier, and records any optional safety steps that may be skipped.';

                trigger OnAction()
                var
                    Expediter: Codeunit ExpediteShipment;
                    TierCode: Enum RushPricingTierEnum;
                    TierChoice: Integer;
                begin
                    TierChoice := StrMenu('Standard,Express,Priority,Emergency', 2, 'Select rush delivery tier:');
                    if TierChoice = 0 then
                        exit;
                    case TierChoice of
                        1:
                            TierCode := TierCode::Standard;
                        2:
                            TierCode := TierCode::Express;
                        3:
                            TierCode := TierCode::Priority;
                        4:
                            TierCode := TierCode::Emergency;
                    end;
                    Expediter.Expedite(Rec."No.", TierCode);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
