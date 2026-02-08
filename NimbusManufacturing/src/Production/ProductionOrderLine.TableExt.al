namespace Nubimancy.Manufacturing.Production;

tableextension 83011 Prod.OrderLine extends "Prod. Order Line"
{
    fields
    {
        field(83010; NIMQualityCheckpointRequired; Boolean)
        {
            Caption = 'Quality Checkpoint Required';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether a quality checkpoint is required for this production order line.';
        }
        field(83011; NIMEnchantmentSpecification; Text[250])
        {
            Caption = 'Enchantment Specification';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the magical enchantment specifications and requirements for this production line.';
        }
        field(83012; NIMEstimatedMagicalYield; Decimal)
        {
            Caption = 'Estimated Magical Yield';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the estimated magical yield or effectiveness percentage for this production line.';
            MinValue = 0;
            DecimalPlaces = 0 : 2;
        }
    }
}
