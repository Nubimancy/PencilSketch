namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Card page for managing a single named enclosure sponsorship.
/// Shows the sponsorship header details and an embedded subpage of all
/// sponsorship impact reports delivered to the patron for this programme.
/// </summary>
page 57051 NamedEnclosureSponsorshipCard
{
    Caption = 'Named Enclosure Sponsorship';
    PageType = Card;
    AboutTitle = 'About Named Enclosure Sponsorships';
    AboutText = 'A Named Enclosure Sponsorship links a patron to a specific enclosure and conservation programme. The patron receives naming rights displayed on the enclosure, exclusive access experiences, and periodic impact reports documenting the outcomes their funding has supported.';
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = None;
    SourceTable = NamedEnclosureSponsorship;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(SponsorshipNo; Rec.SponsorshipNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique sponsorship number.';
                }
                field(PatronNo; Rec.PatronNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the sponsoring patron.';
                }
                field(PatronName; Rec.PatronName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the patron name.';
                }
                field(EnclosureCode; Rec.EnclosureCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the sponsored enclosure.';
                }
                field(NamingRightsText; Rec.NamingRightsText)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the patron-chosen name displayed on the enclosure.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the current status of the sponsorship.';
                }
            }
            group(Programme)
            {
                Caption = 'Programme Details';

                field(ProgrammeDescription; Rec.ProgrammeDescription)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies the conservation programme associated with this sponsorship.';
                }
            }
            group(Financial)
            {
                Caption = 'Financial & Term';

                field(SponsorshipAmount; Rec.SponsorshipAmount)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the total sponsorship amount committed.';
                }
                field(TermStart; Rec.TermStart)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the start date of the sponsorship term.';
                }
                field(TermEnd; Rec.TermEnd)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the end date of the sponsorship term.';
                }
            }
            part(ImpactReports; SponsorshipImpactReportSubpage)
            {
                Caption = 'Impact Reports';
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = SponsorshipNo = field(SponsorshipNo);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkDelivered)
            {
                Caption = 'Mark Latest Report Delivered';
                ToolTip = 'Marks the most recent undelivered impact report for this sponsorship as delivered to the patron.';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Approval;

                trigger OnAction()
                var
                    SponsorshipRpt: Record SponsorshipImpactReport;
                    DeliveredMsg: Label 'The most recent undelivered impact report has been marked as delivered.';
                    NoPendingMsg: Label 'No undelivered impact reports found for this sponsorship.';
                begin
                    SponsorshipRpt.SetRange(SponsorshipNo, Rec.SponsorshipNo);
                    SponsorshipRpt.SetRange(DeliveredToPatron, false);
                    SponsorshipRpt.SetCurrentKey(SponsorshipNo, PeriodStart);
                    if SponsorshipRpt.FindLast() then begin
                        SponsorshipRpt.DeliveredToPatron := true;
                        SponsorshipRpt.DeliveredDate := Today();
                        SponsorshipRpt.Modify(true);
                        Message(DeliveredMsg);
                    end else
                        Message(NoPendingMsg);
                end;
            }
        }
    }
}
