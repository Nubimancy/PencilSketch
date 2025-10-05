namespace Nimbus.Manufacturing.Extensions;

using Microsoft.Inventory.Item;

tableextension 83000 NIMItemMfgExt extends Item
{
    fields
    {
        field(83000; NIMEnchantmentLevel; Integer)
        {
            Caption = 'Enchantment Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(83001; NIMMagicalSchool; Text[50])
        {
            Caption = 'Magical School';
            DataClassification = CustomerContent;
        }
        field(83002; NIMBasePotency; Decimal)
        {
            Caption = 'Base Potency';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(83003; NIMEnchantmentTemplateNo; Code[20])
        {
            Caption = 'Enchantment Template No.';
            TableRelation = "Enchantment Template";
            DataClassification = CustomerContent;
        }
        field(83004; NIMRequiresMagicalInspection; Boolean)
        {
            Caption = 'Requires Magical Inspection';
            DataClassification = CustomerContent;
        }
        field(83005; NIMMagicalComponentSpecNo; Code[20])
        {
            Caption = 'Magical Component Spec No.';
            TableRelation = "Magical Component Spec";
            DataClassification = CustomerContent;
        }
    }
}
