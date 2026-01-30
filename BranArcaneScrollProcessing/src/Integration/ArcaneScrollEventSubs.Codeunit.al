namespace Nubimancy.ArcaneScroll.Integration;

using Nubimancy.ArcaneScroll.Climate;

codeunit 51005 "Arcane Scroll Event Subs"
{
    Caption = 'Arcane Scroll Event Subscribers';

    var
        PreservationAlertMsg: Label 'Preservation alert: Item %1 has climate sensitivity %2. Verify preservation compatibility at destination.', Comment = '%1 = Item No., %2 = Sensitivity';

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Preservation Manager", 'OnAfterCalculateEffectiveness', '', false, false)]
    local procedure OnAfterPreservationCalculation(ItemNo: Code[20]; LocationCode: Code[10]; EffectivenessPct: Decimal)
    begin
        // Integration point: Feed preservation alerts into Bran's route planning
        // Integration point: Feed preservation data into Thorin's barrel tracking
        if EffectivenessPct < 50 then
            NotifyRoutePlanning(ItemNo, LocationCode, EffectivenessPct);
    end;

    local procedure NotifyRoutePlanning(ItemNo: Code[20]; LocationCode: Code[10]; EffectivenessPct: Decimal)
    begin
        // Placeholder for cross-PTE event publishing
        // Bran's Mystical Route Planning Phase 4 consumes this
        // Thorin's Ale Quality Tracking Phase 2 consumes this
    end;
}
