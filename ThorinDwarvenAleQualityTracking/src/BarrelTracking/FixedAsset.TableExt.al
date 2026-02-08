namespace Nubimancy.AleQuality.BarrelTracking;

using Nubimancy.AleQuality.Preservation;

tableextension 62030 FixedAssetAleExt extends "Fixed Asset"
{
    fields
    {
        field(62000; PTEIsEnchantedBarrel; Boolean)
        {
            Caption = 'Is Enchanted Barrel';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this fixed asset is an enchanted preservation barrel.';
        }
        field(62001; PTEBarrelNo.; Code[20])
        {
            Caption = 'Barrel No.';
            DataClassification = CustomerContent;
            TableRelation = "Barrel Asset"."No.";
            ToolTip = 'Specifies the linked barrel asset record for lifecycle management.';
        }
        field(62002; PTEEnchantmentDate; Date)
        {
            Caption = 'Enchantment Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date this barrel was last enchanted.';
        }
        field(62003; PTEEnchantmentType; Text[50])
        {
            Caption = 'Enchantment Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the preservation enchantment type applied to this barrel.';
        }
        field(62004; PTECurrentPreservationLevel; Enum "Preservation Level")
        {
            Caption = 'Current Preservation Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current preservation effectiveness level of this barrel.';
        }
        field(62005; NextRe-enchantmentDate; Date)
        {
            Caption = 'Next Re-enchantment Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the scheduled date for the next re-enchantment.';
        }
        field(62006; Re-enchantmentCount; Integer)
        {
            Caption = 'Re-enchantment Count';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of re-enchantments performed on this barrel.';
            MinValue = 0;
        }
    }
}
