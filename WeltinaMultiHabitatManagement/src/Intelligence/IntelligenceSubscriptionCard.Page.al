namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// Card page for managing a single creature intelligence subscription.
/// Displays all subscription configuration including client, tier, active status,
/// covered territories and species, and subscription dates.
/// Includes a subpage showing all reports generated for this subscription
/// and actions to generate a new report for a custom date range.
/// </summary>
page 58028 IntelligenceSubscriptionCard
{
    Caption = 'Intelligence Subscription Card';
    PageType = Card;
    SourceTable = IntelligenceSubscription;
    ApplicationArea = 'Nubimancy-Conservation';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(SubscriptionNo.; Rec.SubscriptionNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique subscription number.';
                }
                field(ClientNo.; Rec.ClientNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscribing client.';
                    ShowMandatory = true;
                }
                field(ClientName; Rec.ClientName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the name of the subscribing client.';
                    Editable = false;
                }
                field(SubscriptionTier; Rec.SubscriptionTier)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the tier of intelligence data included in reports for this subscription.';
                    ShowMandatory = true;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this subscription is currently active.';
                }
            }
            group(Coverage)
            {
                Caption = 'Coverage';

                field(CoveredTerritoryCodes; Rec.CoveredTerritoryCodes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the warden territory codes (semicolon-separated) included in intelligence reports.';
                    MultiLine = true;
                }
                field(CoveredSpeciesCodes; Rec.CoveredSpeciesCodes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the species codes (semicolon-separated) for intelligence reporting. Used by Premium tier to query behavioral logs.';
                    MultiLine = true;
                }
            }
            group(Dates)
            {
                Caption = 'Subscription Dates';

                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date on which this subscription became active.';
                }
                field(RenewalDate; Rec.RenewalDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date on which this subscription is due for renewal.';
                    Style = Attention;
                    StyleExpr = (Rec.RenewalDate <= Today()) and Rec.Active;
                }
            }
            group(Contact)
            {
                Caption = 'Contact';

                field(ContactName; Rec.ContactName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the primary contact name at the subscribing organisation.';
                }
                field(ContactEmail; Rec.ContactEmail)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the email address for report delivery and renewal communications.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies any additional notes or special instructions for this subscription.';
                    MultiLine = true;
                }
            }
        }
        area(FactBoxes)
        {
            part(ReportSubpage; IntelligenceReportList)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Generated Reports';
                SubPageLink = SubscriptionNo. = field(SubscriptionNo.);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateReportNow)
            {
                Caption = 'Generate Report Now';
                Image = CreateReport;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Generates an intelligence report for this subscription covering the current calendar month.';

                trigger OnAction()
                var
                    Generator: Codeunit IntelligenceReportGenerator;
                    PeriodStart: Date;
                    PeriodEnd: Date;
                begin
                    PeriodStart := CalcDate('<-CM>', Today());
                    PeriodEnd := CalcDate('<CM>', Today());
                    Generator.GenerateReports(PeriodStart, PeriodEnd);
                    CurrPage.ReportSubpage.Page.Update(false);
                    Message('Report generated for subscription %1 (%2 to %3).', Rec.SubscriptionNo., PeriodStart, PeriodEnd);
                end;
            }
        }
        area(Promoted)
        {
            actionref(GenerateReportNow_Promoted; GenerateReportNow)
            {
            }
        }
    }
}
