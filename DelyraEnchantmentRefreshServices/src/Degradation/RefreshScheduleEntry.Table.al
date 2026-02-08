namespace Nubimancy.EnchantRefresh.Degradation;

using Nubimancy.EnchantRefresh.CoreModel;

table 60020 RefreshScheduleEntry
{
    Caption = 'Refresh Schedule Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this schedule entry.';
        }
        field(2; ServiceContractNo; Code[20])
        {
            Caption = 'Service Contract No.';
            TableRelation = "Service Contract Header"."Contract No.";
            ToolTip = 'Specifies the service contract this entry is generated from.';
        }
        field(3; ServiceItemNo; Code[20])
        {
            Caption = 'Service Item No.';
            TableRelation = "Service Item"."No.";
            ToolTip = 'Specifies the service item to be refreshed.';
        }
        field(4; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer for this scheduled refresh.';
        }
        field(10; ScheduledDate; Date)
        {
            Caption = 'Scheduled Date';
            ToolTip = 'Specifies the date the refresh is scheduled for.';
        }
        field(11; EnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type to be refreshed.';
        }
        field(12; RefreshMethod; Enum RefreshMethod)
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
        field(21; RefreshOrderNo; Code[20])
        {
            Caption = 'Refresh Order No.';
            ToolTip = 'Specifies the refresh order created from this schedule entry.';
        }
        field(30; PredictedEffectivenessPct; Decimal)
        {
            Caption = 'Predicted Effectiveness %';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the predicted effectiveness at the scheduled date.';
        }
        field(31; PredictedDegradationLevel; Enum DegradationLevel)
        {
            Caption = 'Predicted Degradation Level';
            ToolTip = 'Specifies the predicted degradation level at the scheduled date.';
        }
        field(40; MaterialsReserved; Boolean)
        {
            Caption = 'Materials Reserved';
            ToolTip = 'Specifies whether required materials have been reserved for this refresh.';
        }
        field(41; MaterialReadiness; Option)
        {
            Caption = 'Material Readiness';
            OptionCaption = 'Unknown,Ready,Partial,Not Available';
            OptionMembers = Unknown,Ready,Partial,"Not Available";
            ToolTip = 'Specifies the readiness status of required materials.';
        }
        field(50; NotificationSent; Boolean)
        {
            Caption = 'Notification Sent';
            ToolTip = 'Specifies whether a notification has been sent to the client for this appointment.';
        }
        field(51; NotificationDate; Date)
        {
            Caption = 'Notification Date';
            ToolTip = 'Specifies the date the notification was sent.';
        }
        field(60; PriorityLevel; Option)
        {
            Caption = 'Priority Level';
            OptionCaption = 'Standard,High,Rush';
            OptionMembers = Standard,High,Rush;
            ToolTip = 'Specifies the priority level from the service contract.';
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(DateKey; ScheduledDate, Status)
        {
        }
        key(ContractKey; ServiceContractNo, ScheduledDate)
        {
        }
        key(CustomerKey; CustomerNo, ScheduledDate)
        {
        }
    }
}
