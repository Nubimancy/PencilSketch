namespace Nubimancy.EnchantRefresh.Degradation;

using Nubimancy.EnchantRefresh.CoreModel;

table 60020 "Refresh Schedule Entry"
{
    Caption = 'Refresh Schedule Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this schedule entry.';
        }
        field(2; "Service Contract No."; Code[20])
        {
            Caption = 'Service Contract No.';
            TableRelation = "Service Contract Header"."Contract No.";
            ToolTip = 'Specifies the service contract this entry is generated from.';
        }
        field(3; "Service Item No."; Code[20])
        {
            Caption = 'Service Item No.';
            TableRelation = "Service Item"."No.";
            ToolTip = 'Specifies the service item to be refreshed.';
        }
        field(4; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer for this scheduled refresh.';
        }
        field(10; "Scheduled Date"; Date)
        {
            Caption = 'Scheduled Date';
            ToolTip = 'Specifies the date the refresh is scheduled for.';
        }
        field(11; "Enchantment Type Code"; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = "Enchantment Type".Code;
            ToolTip = 'Specifies the enchantment type to be refreshed.';
        }
        field(12; "Refresh Method"; Enum "Refresh Method")
        {
            Caption = 'Refresh Method';
            ToolTip = 'Specifies the planned refresh method.';
        }
        field(20; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Scheduled,Confirmed,In Progress,Completed,Cancelled,Rescheduled';
            OptionMembers = Scheduled,Confirmed,"In Progress",Completed,Cancelled,Rescheduled;
            ToolTip = 'Specifies the status of this schedule entry.';
        }
        field(21; "Refresh Order No."; Code[20])
        {
            Caption = 'Refresh Order No.';
            ToolTip = 'Specifies the refresh order created from this schedule entry.';
        }
        field(30; "Predicted Effectiveness Pct"; Decimal)
        {
            Caption = 'Predicted Effectiveness %';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the predicted effectiveness at the scheduled date.';
        }
        field(31; "Predicted Degradation Level"; Enum "Degradation Level")
        {
            Caption = 'Predicted Degradation Level';
            ToolTip = 'Specifies the predicted degradation level at the scheduled date.';
        }
        field(40; "Materials Reserved"; Boolean)
        {
            Caption = 'Materials Reserved';
            ToolTip = 'Specifies whether required materials have been reserved for this refresh.';
        }
        field(41; "Material Readiness"; Option)
        {
            Caption = 'Material Readiness';
            OptionCaption = 'Unknown,Ready,Partial,Not Available';
            OptionMembers = Unknown,Ready,Partial,"Not Available";
            ToolTip = 'Specifies the readiness status of required materials.';
        }
        field(50; "Notification Sent"; Boolean)
        {
            Caption = 'Notification Sent';
            ToolTip = 'Specifies whether a notification has been sent to the client for this appointment.';
        }
        field(51; "Notification Date"; Date)
        {
            Caption = 'Notification Date';
            ToolTip = 'Specifies the date the notification was sent.';
        }
        field(60; "Priority Level"; Option)
        {
            Caption = 'Priority Level';
            OptionCaption = 'Standard,High,Rush';
            OptionMembers = Standard,High,Rush;
            ToolTip = 'Specifies the priority level from the service contract.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(DateKey; "Scheduled Date", Status)
        {
        }
        key(ContractKey; "Service Contract No.", "Scheduled Date")
        {
        }
        key(CustomerKey; "Customer No.", "Scheduled Date")
        {
        }
    }
}
