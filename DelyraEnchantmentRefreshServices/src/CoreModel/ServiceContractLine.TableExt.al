namespace Nubimancy.EnchantRefresh.CoreModel;

tableextension 60001 ServContractLineEnchantExt extends "Service Contract Line"
{
    fields
    {
        field(60000; PTEEnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            DataClassification = CustomerContent;
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type covered by this contract line.';
        }
        field(60001; PTEQualityGuarantee; Text[100])
        {
            Caption = 'Quality Guarantee';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the quality guarantee terms for this enchantment refresh line.';
        }
        field(60002; PTEMinEffectivenessPct; Decimal)
        {
            Caption = 'Minimum Effectiveness %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the minimum effectiveness percentage guaranteed after each refresh.';
        }
        field(60003; PTERefreshMethod; Enum RefreshMethod)
        {
            Caption = 'Refresh Method';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the refresh method to be used for this contract line.';
        }
    }
}
