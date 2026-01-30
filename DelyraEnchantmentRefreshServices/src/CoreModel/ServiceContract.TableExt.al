namespace Nubimancy.EnchantRefresh.CoreModel;

tableextension 60000 "Service Contract Enchant Ext" extends "Service Contract Header"
{
    fields
    {
        field(60000; "Refresh Frequency (Days)"; Integer)
        {
            Caption = 'Refresh Frequency (Days)';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the number of days between scheduled enchantment refreshes under this contract.';
        }
        field(60001; "Material Inclusion"; Boolean)
        {
            Caption = 'Material Inclusion';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the contract includes all required materials at no additional charge.';
        }
        field(60002; "Enchant Priority Level"; Option)
        {
            Caption = 'Enchantment Priority Level';
            DataClassification = CustomerContent;
            OptionCaption = 'Standard,High,Rush';
            OptionMembers = Standard,High,Rush;
            ToolTip = 'Specifies the priority level for enchantment refresh services under this contract.';
        }
        field(60003; "Enchant Contract Status"; Enum "Enchant Contract Status")
        {
            Caption = 'Enchantment Contract Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current enchantment contract status.';
        }
        field(60004; "Last Refresh Date"; Date)
        {
            Caption = 'Last Refresh Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent enchantment refresh under this contract.';
        }
        field(60005; "Next Scheduled Refresh"; Date)
        {
            Caption = 'Next Scheduled Refresh';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the next scheduled enchantment refresh date based on contract frequency.';
        }
        field(60006; "Total Refreshes Completed"; Integer)
        {
            Caption = 'Total Refreshes Completed';
            DataClassification = CustomerContent;
            Editable = false;
            ToolTip = 'Specifies the total number of enchantment refreshes completed under this contract.';
        }
        field(60007; "Quality Guarantee Level"; Text[50])
        {
            Caption = 'Quality Guarantee Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the quality guarantee level for refresh services (e.g., Premium, Standard).';
        }
        field(60008; "Renewal Reminder Date"; Date)
        {
            Caption = 'Renewal Reminder Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date to send a renewal reminder for this contract.';
        }
    }
}
