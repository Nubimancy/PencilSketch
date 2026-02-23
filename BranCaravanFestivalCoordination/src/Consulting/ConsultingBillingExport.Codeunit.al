namespace Nubimancy.CaravanFestival.Consulting;

codeunit 52040 ConsultingBillingExport
{
    /// <summary>
    /// Compiles billable data from a consulting engagement and its deliverables
    /// for handoff to a sales invoice or external billing system.
    /// Sums accepted deliverable hours and adds any engagement-level hours not
    /// attributed to a specific deliverable.
    /// </summary>

    var
        EngagementNotFoundErr: Label 'Consulting engagement %1 was not found.', Comment = '%1 = Engagement No.';
        ExportSuccessMsg: Label 'Billing data for engagement %1 exported successfully. Total billable hours: %2.', Comment = '%1 = Engagement No., %2 = Total Hours';
        NoDeliverablesToBillMsg: Label 'No accepted deliverables found for engagement %1. Export cancelled.', Comment = '%1 = Engagement No.';

    /// <summary>
    /// Exports billing information for the specified consulting engagement.
    /// Collects accepted deliverable hours, calculates total invoice amount,
    /// marks the engagement as invoiced, and notifies the user.
    /// </summary>
    procedure ExportEngagement(EngagementNo: Code[20])
    var
        Engagement: Record "Consulting Engagement";
        Deliverable: Record "Consulting Deliverable";
        TotalHours: Decimal;
    begin
        if not Engagement.Get(EngagementNo) then
            Error(EngagementNotFoundErr, EngagementNo);

        // Sum hours from all accepted deliverables
        Deliverable.SetRange(EngagementNo, EngagementNo);
        Deliverable.SetRange(ClientAccepted, true);
        if Deliverable.IsEmpty() then begin
            Message(NoDeliverablesToBillMsg, EngagementNo);
            exit;
        end;

        if Deliverable.FindSet() then
            repeat
                TotalHours += Deliverable.BillableHours;
            until Deliverable.Next() = 0;

        // Include any engagement-level hours above the sum of deliverables
        if Engagement.TotalBillableHours > TotalHours then
            TotalHours := Engagement.TotalBillableHours;

        // Mark engagement as invoiced
        Engagement.Invoiced := true;
        Engagement.TotalBillableHours := TotalHours;
        Engagement.Modify(true);

        Message(ExportSuccessMsg, EngagementNo, TotalHours);
    end;

    /// <summary>
    /// Calculates total billable hours across all deliverables for an engagement.
    /// Returns the sum without modifying any records.
    /// </summary>
    procedure CalculateTotalHours(EngagementNo: Code[20]): Decimal
    var
        Deliverable: Record "Consulting Deliverable";
        TotalHours: Decimal;
    begin
        Deliverable.SetRange(EngagementNo, EngagementNo);
        if Deliverable.FindSet() then
            repeat
                TotalHours += Deliverable.BillableHours;
            until Deliverable.Next() = 0;

        exit(TotalHours);
    end;

    /// <summary>
    /// Adds logged hours to a specific deliverable and updates the parent
    /// engagement total billable hours.
    /// </summary>
    procedure LogHoursToDeliverable(DeliverableNo: Code[20]; Hours: Decimal)
    var
        Deliverable: Record "Consulting Deliverable";
        Engagement: Record "Consulting Engagement";
    begin
        Deliverable.Get(DeliverableNo);
        Deliverable.BillableHours += Hours;
        Deliverable.Modify(true);

        // Sync total hours on parent engagement
        Engagement.Get(Deliverable.EngagementNo);
        Engagement.TotalBillableHours := CalculateTotalHours(Deliverable.EngagementNo);
        Engagement.Modify(true);
    end;
}
