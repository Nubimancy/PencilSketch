namespace Nubimancy.MultiPlanar.Stability;

using Nubimancy.MultiPlanar.Foundation;
using Nubimancy.MultiPlanar.Resources;

codeunit 59004 "Material Stability Analyzer"
{
    /// <summary>
    /// Tracks material behavior across dimensional boundaries.
    /// Materials age differently in pocket dimensions:
    /// - Stable: no degradation (aging rate = 1.0)
    /// - Sensitive: ages slower (aging rate < 1.0, e.g., Moonwood)
    /// - Volatile: ages faster (aging rate > 1.0, e.g., Dragon Scale)
    /// - Unstable: unpredictable degradation, not recommended for pocket dimension use
    /// </summary>

    procedure RecordStabilityObservation(ItemNo: Code[20]; WorkCenterCode: Code[20]; DimensionDaysExposed: Decimal; AgingRateFactor: Decimal; Rating: Enum "Stability Rating"; QualityImpact: Text[250])
    var
        StabilityRec: Record "Material Stability Record";
        DimWorkCenter: Record "Dimensional Work Center";
        RealWorldEquiv: Decimal;
    begin
        DimWorkCenter.Get(WorkCenterCode);

        // Real-world equivalent aging accounts for the aging rate factor
        // e.g., 30 dimension days with aging rate 0.67 = 20 real-world equivalent days (slower aging)
        // e.g., 30 dimension days with aging rate 1.67 = 50 real-world equivalent days (faster aging)
        RealWorldEquiv := DimensionDaysExposed * AgingRateFactor;

        StabilityRec.Init();
        StabilityRec."Item No." := ItemNo;
        StabilityRec."Dimensional Work Center" := WorkCenterCode;
        StabilityRec."Stability Rating" := Rating;
        StabilityRec."Dimension Days Exposed" := DimensionDaysExposed;
        StabilityRec."Real World Days Equivalent" := RealWorldEquiv;
        StabilityRec."Aging Rate Factor" := AgingRateFactor;
        StabilityRec."Observation Date" := Today();
        StabilityRec."Quality Impact" := QualityImpact;
        StabilityRec."Degradation Detected" := AgingRateFactor > 1.2;
        StabilityRec.Insert(true);
    end;

    procedure GetSubstituteRecommendation(ItemNo: Code[20]): Code[20]
    var
        StabilityRec: Record "Material Stability Record";
    begin
        StabilityRec.SetRange("Item No.", ItemNo);
        StabilityRec.SetFilter("Substitute Item No.", '<>%1', '');
        if StabilityRec.FindLast() then
            exit(StabilityRec."Substitute Item No.");
        exit('');
    end;

    procedure SetSubstituteItem(ItemNo: Code[20]; SubstituteItemNo: Code[20])
    var
        StabilityRec: Record "Material Stability Record";
    begin
        StabilityRec.SetRange("Item No.", ItemNo);
        if StabilityRec.FindLast() then begin
            StabilityRec."Substitute Item No." := SubstituteItemNo;
            StabilityRec.Modify(true);
        end;
    end;

    procedure IsSafeForDimension(ItemNo: Code[20]): Boolean
    var
        StabilityRec: Record "Material Stability Record";
        StabilityEnum: Enum "Stability Rating";
    begin
        StabilityRec.SetRange("Item No.", ItemNo);
        if StabilityRec.FindLast() then
            exit(not (StabilityRec."Stability Rating" in [StabilityEnum::Volatile, StabilityEnum::Unstable]));
        exit(true); // No records = assume safe
    end;

    procedure CalculateEffectiveAging(DimensionDays: Decimal; AgingRateFactor: Decimal): Decimal
    begin
        // Returns the real-world equivalent aging days
        exit(DimensionDays * AgingRateFactor);
    end;

    procedure CheckBOMLineStability(ProductionBOMNo: Code[20]): Boolean
    var
        ProdBOMLine: Record "Production BOM Line";
        StabilityEnum: Enum "Stability Rating";
        AllSafe: Boolean;
    begin
        AllSafe := true;
        ProdBOMLine.SetRange("Production BOM No.", ProductionBOMNo);
        ProdBOMLine.SetRange(Type, ProdBOMLine.Type::Item);
        ProdBOMLine.SetLoadFields("No.");
        if ProdBOMLine.FindSet() then
            repeat
                if not IsSafeForDimension(ProdBOMLine."No.") then begin
                    AllSafe := false;
                    Message(VolatileBOMComponentLbl, ProdBOMLine."No.", ProductionBOMNo);
                end;
            until ProdBOMLine.Next() = 0;
        exit(AllSafe);
    end;

    var
        VolatileBOMComponentLbl: Label 'Material %1 in BOM %2 is rated Volatile or Unstable. Recommend mixing in real-world workshop or using a dimension-stable substitute.', Comment = '%1 = Item No., %2 = BOM No.';
}
