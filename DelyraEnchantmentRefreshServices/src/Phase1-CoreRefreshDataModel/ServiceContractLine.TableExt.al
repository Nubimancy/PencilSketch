namespace Nubimancy.EnchantRefresh.CoreModel;

tableextension 60001 "Serv Contract Line Enchant Ext" extends "Service Contract Line"
{
    fields
    {
        field(60000; "Enchantment Type Code"; Code[20])
        {
            Caption = 'Enchantment Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Enchantment Type".Code;
            ToolTip = 'Specifies the enchantment type covered by this contract line.';
        }
        field(60001; "Quality Guarantee"; Text[100])
        {
            Caption = 'Quality Guarantee';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the quality guarantee terms for this enchantment refresh line.';
        }
        field(60002; "Min Effectiveness Pct"; Decimal)
        {
            Caption = 'Minimum Effectiveness %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the minimum effectiveness percentage guaranteed after each refresh.';
        }
        field(60003; "Refresh Method"; Enum "Refresh Method")
        {
            Caption = 'Refresh Method';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the refresh method to be used for this contract line.';
        }
    }
}
