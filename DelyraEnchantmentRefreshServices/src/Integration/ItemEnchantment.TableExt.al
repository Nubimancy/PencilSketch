namespace Nubimancy.EnchantRefresh.Integration;

using Nubimancy.EnchantRefresh.CoreModel;

tableextension 60004 ItemEnchantmentExt extends Item
{
    fields
    {
        field(60000; PTEEnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            DataClassification = CustomerContent;
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type applied to this item.';
        }
        field(60001; PTELastRefreshDate; Date)
        {
            Caption = 'Last Refresh Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent enchantment refresh for this item.';
        }
        field(60002; PTEDegradationStatus; Enum DegradationLevel)
        {
            Caption = 'Degradation Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current degradation status of the enchantment on this item.';
        }
    }
}
