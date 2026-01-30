namespace Nubimancy.EnchantRefresh.CoreModel;

tableextension 60002 "Service Item Enchant Ext" extends "Service Item"
{
    fields
    {
        field(60000; "Enchantment Type Code"; Code[20])
        {
            Caption = 'Enchantment Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Enchantment Type".Code;
            ToolTip = 'Specifies the type of enchantment applied to this service item.';
        }
        field(60001; "Enchantment Date"; Date)
        {
            Caption = 'Enchantment Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the enchantment was originally applied or last refreshed.';
        }
        field(60002; "Current Effectiveness Pct"; Decimal)
        {
            Caption = 'Current Effectiveness %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the current measured effectiveness of the enchantment.';
        }
        field(60003; "Degradation Level"; Enum "Degradation Level")
        {
            Caption = 'Degradation Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current degradation level of the enchantment on this service item.';
        }
        field(60004; "Last Refresh Date"; Date)
        {
            Caption = 'Last Refresh Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent enchantment refresh.';
        }
        field(60005; "Total Refreshes"; Integer)
        {
            Caption = 'Total Refreshes';
            DataClassification = CustomerContent;
            Editable = false;
            ToolTip = 'Specifies the total number of enchantment refreshes performed on this item.';
        }
        field(60006; "Warranty Registration No."; Code[20])
        {
            Caption = 'Warranty Registration No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the warranty registration number for this enchanted item.';
        }
        field(60007; "Next Predicted Refresh"; Date)
        {
            Caption = 'Next Predicted Refresh';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the predicted date for the next required enchantment refresh.';
        }
    }
}
