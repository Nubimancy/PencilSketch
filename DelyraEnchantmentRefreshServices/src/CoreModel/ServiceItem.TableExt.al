namespace Nubimancy.EnchantRefresh.CoreModel;

tableextension 60002 ServiceItemEnchantExt extends "Service Item"
{
    fields
    {
        field(60000; EnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            DataClassification = CustomerContent;
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the type of enchantment applied to this service item.';
        }
        field(60001; EnchantmentDate; Date)
        {
            Caption = 'Enchantment Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the enchantment was originally applied or last refreshed.';
        }
        field(60002; CurrentEffectivenessPct; Decimal)
        {
            Caption = 'Current Effectiveness %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the current measured effectiveness of the enchantment.';
        }
        field(60003; DegradationLevel; Enum DegradationLevel)
        {
            Caption = 'Degradation Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current degradation level of the enchantment on this service item.';
        }
        field(60004; LastRefreshDate; Date)
        {
            Caption = 'Last Refresh Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent enchantment refresh.';
        }
        field(60005; TotalRefreshes; Integer)
        {
            Caption = 'Total Refreshes';
            DataClassification = CustomerContent;
            Editable = false;
            ToolTip = 'Specifies the total number of enchantment refreshes performed on this item.';
        }
        field(60006; WarrantyRegistrationNo; Code[20])
        {
            Caption = 'Warranty Registration No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the warranty registration number for this enchanted item.';
        }
        field(60007; NextPredictedRefresh; Date)
        {
            Caption = 'Next Predicted Refresh';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the predicted date for the next required enchantment refresh.';
        }
    }
}
