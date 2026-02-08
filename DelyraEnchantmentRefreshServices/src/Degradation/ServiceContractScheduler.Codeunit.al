namespace Nubimancy.EnchantRefresh.Degradation;

using Nubimancy.EnchantRefresh.CoreModel;
using Delyra.EnchantmentRefresh;

codeunit 60021 ServiceContractScheduler
{
    var
        NotificationSentMsg: Label 'Notification sent: Scheduled refresh approaching for Contract %1 on %2.', Comment = '%1 = Contract No., %2 = Scheduled Date';
        RenewalReminderMsg: Label 'Renewal reminder: Contract %1 approaching expiry. Recommend renewal with updated terms.', Comment = '%1 = Contract No.';

    /// Generates refresh schedule entries from active service contracts.
    /// Checks all contracts with refresh frequency and creates upcoming appointments.
    procedure GenerateScheduleEntries()
    var
        ContractHeader: Record "Service Contract Header";
    begin
        ContractHeader.SetRange("Enchant Contract Status", "Enchant Contract Status"::Active);
        ContractHeader.SetFilter("Refresh Frequency (Days)", '>0');
        if ContractHeader.FindSet() then
            repeat
                GenerateEntriesForContract(ContractHeader);
            until ContractHeader.Next() = 0;
    end;

    /// Generates schedule entries for a single contract.
    procedure GenerateEntriesForContract(ContractHeader: Record "Service Contract Header")
    var
        ScheduleEntry: Record "Refresh Schedule Entry";
        IntEvents: Codeunit IntegrationEvents;
        NextRefreshDate: Date;
        NotificationLeadDays: Integer;
        IsHandled: Boolean;
        ScheduleEntries: Integer;
    begin
        IntEvents.OnBeforeGenerateSchedule(ContractHeader."Contract No.", IsHandled);
        if IsHandled then
            exit;

        NotificationLeadDays := 10;

        if ContractHeader."Refresh Frequency (Days)" <= 0 then
            exit;

        // Calculate next refresh date
        if ContractHeader."Next Scheduled Refresh" <> 0D then
            NextRefreshDate := ContractHeader."Next Scheduled Refresh"
        else if ContractHeader."Last Refresh Date" <> 0D then
            NextRefreshDate := ContractHeader."Last Refresh Date" + ContractHeader."Refresh Frequency (Days)"
        else
            NextRefreshDate := Today() + ContractHeader."Refresh Frequency (Days)";

        // Check if entry already exists
        ScheduleEntry.SetRange("Service Contract No.", ContractHeader."Contract No.");
        ScheduleEntry.SetRange("Scheduled Date", NextRefreshDate);
        ScheduleEntry.SetFilter(Status, '%1|%2', RefreshScheduleStatus::Scheduled, RefreshScheduleStatus::Confirmed);
        if not ScheduleEntry.IsEmpty() then
            exit;

        // Create new schedule entry
        ScheduleEntry.Init();
        ScheduleEntry."Service Contract No." := ContractHeader."Contract No.";
        ScheduleEntry."Customer No." := ContractHeader."Customer No.";
        ScheduleEntry."Scheduled Date" := NextRefreshDate;
        ScheduleEntry.Status := RefreshScheduleStatus::Scheduled;
        ScheduleEntry."Priority Level" := ContractHeader."Enchant Priority Level";
        ScheduleEntry.Insert(true);

        ScheduleEntries := 1;

        // Send advance notification
        if (NextRefreshDate - Today()) <= NotificationLeadDays then
            SendScheduleNotification(ScheduleEntry, ContractHeader);

        IntEvents.OnAfterGenerateSchedule(ContractHeader."Contract No.", ScheduleEntries);
    end;

    /// Checks for contracts approaching renewal and generates reminders.
    procedure CheckContractRenewals()
    var
        ContractHeader: Record "Service Contract Header";
        RenewalReminderDays: Integer;
    begin
        RenewalReminderDays := 30;

        ContractHeader.SetRange("Enchant Contract Status", "Enchant Contract Status"::Active);
        ContractHeader.SetFilter("Renewal Reminder Date", '<>%1', 0D);
        ContractHeader.SetFilter("Renewal Reminder Date", '..%1', Today() + RenewalReminderDays);
        if ContractHeader.FindSet() then
            repeat
                SendRenewalReminder(ContractHeader);
            until ContractHeader.Next() = 0;
    end;

    /// Sends a notification for an upcoming scheduled refresh.
    local procedure SendScheduleNotification(ScheduleEntry: Record "Refresh Schedule Entry"; ContractHeader: Record "Service Contract Header")
    begin
        ScheduleEntry."Notification Sent" := true;
        ScheduleEntry."Notification Date" := Today();
        ScheduleEntry.Modify(true);
        // Integration: Nimbus Core Communication Hub sends client notification
        Message(NotificationSentMsg,
            ContractHeader."Contract No.", ScheduleEntry."Scheduled Date");
    end;

    /// Sends a renewal reminder for an expiring contract.
    local procedure SendRenewalReminder(ContractHeader: Record "Service Contract Header")
    begin
        // Integration: Nimbus Core Communication Hub sends renewal reminder
        Message(RenewalReminderMsg,
            ContractHeader."Contract No.");
    end;
}
