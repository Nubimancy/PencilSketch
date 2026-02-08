namespace Nubimancy.Manufacturing.Production;

tableextension 83010 ProductionOrder extends "Production Order"
{
    fields
    {
        field(83010; NIMCustomOrderNo.; Code[20])
        {
            Caption = 'Custom Order No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the custom commission order number associated with this production order.';
        }
        field(83011; NIMEnchantmentLevel; Integer)
        {
            Caption = 'Enchantment Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the magical manufacturing level required for this production order (0-10).';
            MinValue = 0;
            MaxValue = 10;
        }
        field(83012; NIMMagicalComponentRequired; Boolean)
        {
            Caption = 'Magical Component Required';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this production order requires magical components during manufacturing.';
        }
        field(83013; NIMPriorityRating; Integer)
        {
            Caption = 'Priority Rating';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the priority level for this production order (1=Lowest, 5=Highest).';
            MinValue = 1;
            MaxValue = 5;
        }
        field(83014; NIMProductionNotes; Text[250])
        {
            Caption = 'Production Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies additional notes and instructions for production operations.';
        }
    }
}
