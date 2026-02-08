namespace Nubimancy.EnchantRefresh.CoreModel;

using Delyra.EnchantmentRefresh;

tableextension 60000 ServiceContractEnchantExt extends "Service Contract Header"
{
    fields
    {
        field(60000; PTERefreshFrequencyDays; Integer)
        {
            Caption = 'Refresh Frequency (Days)';
            DataClassification = CustomerContent;
            MinValue = 0;
            ToolTip = 'Specifies the number of days between scheduled enchantment refreshes under this contract.';

            trigger OnValidate()
            var
                IntEvents: Codeunit IntegrationEvents;
                IsValid: Boolean;
                IsHandled: Boolean;
            begin
                IsValid := true;
                IntEvents.OnBeforeValidateRefreshFrequency(Rec."Contract No.", Rec.PTERefreshFrequencyDays, IsValid, IsHandled);
                if IsHandled and not IsValid then
                    Error('Invalid refresh frequency specified.');

                IntEvents.OnBeforeValidateContractFrequency(Rec."Contract No.", Rec.PTERefreshFrequencyDays, IsValid, '', IsHandled);
                if IsHandled and not IsValid then
                    Error('Invalid refresh frequency for this contract type.');
            end;
        }
        field(60001; PTEMaterialInclusion; Boolean)
        {
            Caption = 'Material Inclusion';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the contract includes all required materials at no additional charge.';
        }
        field(60002; PTEEnchantPriorityLevel; Option)
        {
            Caption = 'Enchantment Priority Level';
            DataClassification = CustomerContent;
            OptionCaption = 'Standard,High,Rush';
            OptionMembers = Standard,High,Rush;
            ToolTip = 'Specifies the priority level for enchantment refresh services under this contract.';
        }
        field(60003; PTEEnchantContractStatus; Enum EnchantContractStatus)
        {
            Caption = 'Enchantment Contract Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current enchantment contract status.';
        }
        field(60004; PTELastRefreshDate; Date)
        {
            Caption = 'Last Refresh Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent enchantment refresh under this contract.';
        }
        field(60005; PTENextScheduledRefresh; Date)
        {
            Caption = 'Next Scheduled Refresh';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the next scheduled enchantment refresh date based on contract frequency.';
        }
        field(60006; PTETotalRefreshesCompleted; Integer)
        {
            Caption = 'Total Refreshes Completed';
            DataClassification = CustomerContent;
            Editable = false;
            ToolTip = 'Specifies the total number of enchantment refreshes completed under this contract.';
        }
        field(60007; PTEQualityGuaranteeLevel; Text[50])
        {
            Caption = 'Quality Guarantee Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the quality guarantee level for refresh services (e.g., Premium, Standard).';
        }
        field(60008; PTERenewalReminderDate; Date)
        {
            Caption = 'Renewal Reminder Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date to send a renewal reminder for this contract.';
        }
    }

    /// Activates the enchantment refresh contract.
    procedure ActivateContract()
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeActivateContract(Rec, IsHandled);
        if IsHandled then
            exit;

        Rec.PTEEnchantContractStatus := Rec.PTEEnchantContractStatus::Active;
        if Rec.PTERefreshFrequencyDays > 0 then
            Rec.PTENextScheduledRefresh := Today() + Rec.PTERefreshFrequencyDays;
        Rec.Modify(true);

        IntEvents.OnAfterActivateContract(Rec);
    end;

    /// Renews the enchantment refresh contract.
    procedure RenewContract()
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeRenewContract(Rec, IsHandled);
        if IsHandled then
            exit;

        Rec.PTEEnchantContractStatus := Rec.PTEEnchantContractStatus::Active;
        if Rec.PTERefreshFrequencyDays > 0 then
            Rec.PTENextScheduledRefresh := Today() + Rec.PTERefreshFrequencyDays;
        Rec.PTERenewalReminderDate := CalcDate('<+1Y>', Today()); // Set next renewal reminder
        Rec.Modify(true);

        IntEvents.OnAfterRenewContract(Rec);
    end;

    /// Suspends the enchantment refresh contract.
    procedure SuspendContract()
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeSuspendContract(Rec, IsHandled);
        if IsHandled then
            exit;

        Rec.PTEEnchantContractStatus := Rec.PTEEnchantContractStatus::Suspended;
        Rec.Modify(true);

        IntEvents.OnAfterSuspendContract(Rec);
    end;
}
