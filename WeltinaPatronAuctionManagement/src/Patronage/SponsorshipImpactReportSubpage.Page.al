namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Subpage listing all sponsorship impact reports for a single named enclosure sponsorship.
/// Embedded in the NamedEnclosureSponsorshipCard page as a FastTab.
/// </summary>
page 57052 SponsorshipImpactReportSubpage
{
    Caption = 'Sponsorship Impact Reports';
    PageType = ListPart;
    ApplicationArea = 'Nubimancy-Conservation';
    SourceTable = SponsorshipImpactReport;

    layout
    {
        area(Content)
        {
            repeater(Reports)
            {
                field(ReportNo; Rec.ReportNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the report number.';
                }
                field(ReportDate; Rec.ReportDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the report was generated.';
                }
                field(PeriodStart; Rec.PeriodStart)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the start of the reporting period.';
                }
                field(PeriodEnd; Rec.PeriodEnd)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the end of the reporting period.';
                }
                field(Summary; Rec.Summary)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the conservation outcome summary for this period.';
                }
                field(DeliveredToPatron; Rec.DeliveredToPatron)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this report has been delivered to the patron.';
                }
                field(DeliveredDate; Rec.DeliveredDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the report was delivered.';
                }
            }
        }
    }
}
