namespace Nubimancy.Manufacturing.Production;

tableextension 83012 ProductionBOMHeader extends "Production BOM Header"
{
    fields
    {
        field(83010; BOMVersionNotes; Text[250])
        {
            Caption = 'BOM Version Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies version notes and change history for this bill of materials.';
        }
        field(83011; MagicalComponentClassification; Text[50])
        {
            Caption = 'Magical Component Classification';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the magical component classification for components in this BOM.';
        }
        field(83012; ContainsRareMaterials; Boolean)
        {
            Caption = 'Contains Rare Materials';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this BOM contains rare or precious materials requiring special handling.';
        }
    }
}
