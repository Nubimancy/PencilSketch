namespace Nubimancy.Manufacturing.Production;

codeunit 83011 "BOM Management"
{
    /// <summary>
    /// Calculates the total cost rollup for a production BOM.
    /// </summary>
    /// <param name="BOMNo">The production BOM number.</param>
    /// <returns>The total calculated cost of the BOM.</returns>
    procedure CalculateBOMCost(BOMNo: Code[20]): Decimal
    var
        ProductionBOMHeader: Record "Production BOM Header";
        ProductionBOMLine: Record "Production BOM Line";
        Item: Record Item;
        TotalCost: Decimal;
        ComponentCost: Decimal;
    begin
        if not ProductionBOMHeader.Get(BOMNo) then
            exit(0);

        TotalCost := 0;
        ProductionBOMLine.SetRange("Production BOM No.", BOMNo);
        ProductionBOMLine.SetRange("Version Code", ProductionBOMHeader."Version Nos.");
        ProductionBOMLine.SetLoadFields(Type, "No.", "Quantity per");
        if ProductionBOMLine.FindSet() then
            repeat
                if ProductionBOMLine.Type = ProductionBOMLine.Type::Item then begin
                    Item.SetLoadFields("Unit Cost");
                    if Item.Get(ProductionBOMLine."No.") then begin
                        ComponentCost := Item."Unit Cost" * ProductionBOMLine."Quantity per";
                        TotalCost += ComponentCost;
                    end;
                end;
            until ProductionBOMLine.Next() = 0;

        exit(TotalCost);
    end;

    /// <summary>
    /// Checks if a production BOM has any substitute items defined.
    /// </summary>
    /// <param name="BOMNo">The production BOM number.</param>
    /// <returns>True if substitutes exist, false otherwise.</returns>
    procedure HasSubstitutes(BOMNo: Code[20]): Boolean
    var
        ProductionBOMLine: Record "Production BOM Line";
    begin
        ProductionBOMLine.SetRange("Production BOM No.", BOMNo);
        ProductionBOMLine.SetFilter("Substitute Item No.", '<>%1', '');
        exit(not ProductionBOMLine.IsEmpty);
    end;

    /// <summary>
    /// Retrieves the substitute item number for a specific BOM line.
    /// </summary>
    /// <param name="BOMNo">The production BOM number.</param>
    /// <param name="LineNo">The BOM line number.</param>
    /// <returns>The substitute item number, or empty string if none exists.</returns>
    procedure GetSubstituteItem(BOMNo: Code[20]; LineNo: Integer): Code[20]
    var
        ProductionBOMLine: Record "Production BOM Line";
    begin
        ProductionBOMLine.SetLoadFields("Substitute Item No.");
        if ProductionBOMLine.Get(BOMNo, '', LineNo) then
            exit(ProductionBOMLine."Substitute Item No.");

        exit('');
    end;
}
