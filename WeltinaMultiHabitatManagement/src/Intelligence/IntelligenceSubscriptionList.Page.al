namespace Nubimancy.MultiHabitat.Intelligence;

/// <summary>
/// List page for browsing and managing creature intelligence subscriptions.
/// Used by Weltina's team to track which external clients subscribe to territory data,
/// their tier level, covered territories and species, and renewal dates.
/// From here users can generate reports for a selected subscription or open the
/// subscription card for full details.
/// </summary>
page 58027 IntelligenceSubscriptionList
{
    Caption = 'Intelligence Subscriptions';
    PageType = List;
    SourceTable = IntelligenceSubscription;
    CardPageId = IntelligenceSubscriptionCard;
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Subscriptions)
            {
                field(SubscriptionNo.; Rec.SubscriptionNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique subscription number.';
                }
                field(ClientNo.; Rec.ClientNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscribing client.';
                }
                field(ClientName; Rec.ClientName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the name of the subscribing client.';
                }
                field(SubscriptionTier; Rec.SubscriptionTier)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the intelligence subscription tier.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether this subscription is currently active.';
                }
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscription start date.';
                }
                field(RenewalDate; Rec.RenewalDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the subscription renewal date.';
                }
                field(CoveredTerritoryCodes; Rec.CoveredTerritoryCodes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the territory codes covered by this subscription.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateReports)
            {
                Caption = 'Generate Reports';
                Image = CreateReport;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Generates intelligence reports for all active subscriptions for the current month period.';

                trigger OnAction()
                var
                    Generator: Codeunit IntelligenceReportGenerator;
                    PeriodStart: Date;
                    PeriodEnd: Date;
                begin
                    PeriodStart := CalcDate('<-CM>', Today());
                    PeriodEnd := CalcDate('<CM>', Today());
                    Generator.GenerateReports(PeriodStart, PeriodEnd);
                    Message('Intelligence reports generated for the period %1 to %2.', PeriodStart, PeriodEnd);
                end;
            }
            action(ViewReports)
            {
                Caption = 'View Reports';
                Image = Report;
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Opens the list of intelligence reports generated for the selected subscription.';
                RunObject = page IntelligenceReportList;
                RunPageLink = SubscriptionNo. = field(SubscriptionNo.);
            }
        }
        area(Promoted)
        {
            actionref(GenerateReports_Promoted; GenerateReports)
            {
            }
            actionref(ViewReports_Promoted; ViewReports)
            {
            }
        }
    }
}
