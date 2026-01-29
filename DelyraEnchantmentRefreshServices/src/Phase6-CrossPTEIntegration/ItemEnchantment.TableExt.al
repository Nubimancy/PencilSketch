namespace Nubimancy.EnchantRefresh.Integration;

using Nubimancy.EnchantRefresh.CoreModel;

tableextension 60004 "Item Enchantment Ext" extends Item
{
    fields
    {
        field(60000; "Enchantment Type Code"; Code[20])
        {
            Caption = 'Enchantment Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Enchantment Type".Code;
            ToolTip = 'Specifies the enchantment type applied to this item.';
        }
        field(60001; "Last Refresh Date"; Date)
        {
            Caption = 'Last Refresh Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent enchantment refresh for this item.';
        }
        field(60002; "Degradation Status"; Enum "Degradation Level")
        {
            Caption = 'Degradation Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current degradation status of the enchantment on this item.';
        }
    }
}
