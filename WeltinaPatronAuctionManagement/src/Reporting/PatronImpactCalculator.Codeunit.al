namespace Nubimancy.PatronAuction.Reporting;

using Nubimancy.PatronAuction.Patronage;

codeunit 57030 "Patron Impact Calculator"
{
    /// <summary>
    /// Aggregates conservation outcomes per patron funding.
    /// Cross-PTE data aggregation from Creature Care and Multi-Habitat.
    /// Generates patron-facing impact reports with funding-to-outcome mapping.
    /// </summary>

    procedure GenerateImpactReport(PatronNo: Code[20]; PeriodStart: Date; PeriodEnd: Date)
    var
        ImpactReport: Record "Impact Report";
        PatronagePledge: Record "Patronage Pledge";
        ConservationSponsorship: Record "Conservation Sponsorship";
        Customer: Record Customer;
        TotalFunding: Decimal;
        ProgramCount: Integer;
        PatronNotFoundErr: Label 'Patron %1 not found.', Comment = '%1 = Patron No.';
        ViewCustomerLbl: Label 'View Customer';
        ErrInfo: ErrorInfo;
    begin
        if not Customer.Get(PatronNo) then begin
            ErrInfo.Message := StrSubstNo(PatronNotFoundErr, PatronNo);
            ErrInfo.DetailedMessage := 'The specified patron customer record does not exist. Verify the patron number is correct.';
            ErrInfo.AddAction(ViewCustomerLbl, Codeunit::"Patron Impact Calculator", 'ShowCustomerCard');
            Error(ErrInfo);
        end;

        // Calculate total funding in period
        PatronagePledge.SetRange("Patron No.", PatronNo);
        PatronagePledge.SetFilter("Pledge Date", '%1..%2', PeriodStart, PeriodEnd);
        if PatronagePledge.FindSet() then
            repeat
                TotalFunding += PatronagePledge."Amount Received";
            until PatronagePledge.Next() = 0;

        // Count conservation programs
        ConservationSponsorship.SetRange("Patron No.", PatronNo);
        ConservationSponsorship.SetRange(Status, ConservationSponsorship.Status::Active);
        ProgramCount := ConservationSponsorship.Count();

        // Create impact report
        ImpactReport.Init();
        ImpactReport."Patron No." := PatronNo;
        ImpactReport."Report Date" := Today();
        ImpactReport."Reporting Period Start" := PeriodStart;
        ImpactReport."Reporting Period End" := PeriodEnd;
        ImpactReport."Total Funding Contributed" := TotalFunding;
        ImpactReport."Conservation Programs Supported" := ProgramCount;

        // Build impact summary
        ImpactReport."Impact Summary" := StrSubstNo(
            'Your %1 contribution enabled %2 conservation programs during this period.',
            TotalFunding, ProgramCount);

        // Build named program reference
        if ConservationSponsorship.FindFirst() then
            ImpactReport."Named Program Reference" :=
                StrSubstNo('%1 %2 Initiative', Customer.Name, ConservationSponsorship."Program Name");

        ImpactReport.Insert(true);
    end;

    procedure CalculatePatronEngagement(PatronNo: Code[20]): Integer
    var
        PatronagePledge: Record "Patronage Pledge";
        ConservationSponsorship: Record "Conservation Sponsorship";
        Score: Integer;
    begin
        // Base score from active pledges
        PatronagePledge.SetRange("Patron No.", PatronNo);
        PatronagePledge.SetRange(Status, PatronagePledge.Status::Active);
        Score += PatronagePledge.Count() * 10;

        // Bonus for sponsorships
        ConservationSponsorship.SetRange("Patron No.", PatronNo);
        ConservationSponsorship.SetRange(Status, ConservationSponsorship.Status::Active);
        Score += ConservationSponsorship.Count() * 20;

        // Cap at 100
        if Score > 100 then
            Score := 100;

        exit(Score);
    end;
}
