namespace Nubimancy.Manufacturing.Production;

tableextension 83000 Item extends Item
{
    fields
    {
        field(83000; ProductionCategory; Text[50])
        {
            Caption = 'Production Category';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the production category for this item, used to classify manufacturing requirements.';
        }
        field(83001; QualityRequirements; Text[250])
        {
            Caption = 'Quality Requirements';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the quality control requirements that must be met during production of this item.';
        }
        field(83002; RetailDisplayData; Text[250])
        {
            Caption = 'Retail Display Data';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies retail display information for this item, used in retail integration scenarios.';
        }
        field(83003; EnchantmentClassification; Text[50])
        {
            Caption = 'Enchantment Classification';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the enchantment classification for this item, used for magical properties and special handling.';
        }
    }
}
