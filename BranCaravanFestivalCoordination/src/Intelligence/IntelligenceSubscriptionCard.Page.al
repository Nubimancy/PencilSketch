namespace Nubimancy.CaravanFestival.Intelligence;

page 52060 IntelligenceSubscriptionCard
{
    ApplicationArea = All;
    Caption = 'Intelligence Subscription Card';
    PageType = Card;
    SourceTable = "Intelligence Subscription";
    AboutTitle = 'About Intelligence Subscriptions';
    AboutText = 'Manage premium intelligence subscriptions for clients. Each subscription tier determines the depth of route difficulty, market, competitor, and cultural data included in generated reports.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(SubscriptionNo; Rec.SubscriptionNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subscription number.';
                }
                field(ClientNo; Rec.ClientNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subscribing client.';
                }
                field(SubscriptionTier; Rec.SubscriptionTier)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subscription tier.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this subscription is active.';
                }
            }
            group(Coverage)
            {
                Caption = 'Coverage';

                field(TerritoryCoverage; Rec.TerritoryCoverage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the territories (city codes) covered by this subscription.';
                    MultiLine = true;
                }
                field(ReportFrequencyDays; Rec.ReportFrequencyDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how often intelligence reports are generated (in days).';
                }
            }
            group(Billing)
            {
                Caption = 'Billing';

                field(MonthlyFee; Rec.MonthlyFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the monthly subscription fee.';
                }
            }
            group(Timeline)
            {
                Caption = 'Timeline';

                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the subscription started.';
                }
                field(RenewalDate; Rec.RenewalDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next renewal date.';
                }
                field(LastReportDate; Rec.LastReportDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the last report was generated.';
                    Editable = false;
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Additional Information';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes.';
                    MultiLine = true;
                }
            }
        }
        area(FactBoxes)
        {
            part(Reports; IntelligenceReportListPart)
            {
                ApplicationArea = All;
                SubPageLink = SubscriptionNo = field(SubscriptionNo);
                Caption = 'Generated Reports';
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateReport)
            {
                ApplicationArea = All;
                Caption = 'Generate Report';
                ToolTip = 'Generate an intelligence report for this subscription covering the current period.';
                Image = Report;
                Enabled = Rec.Active;

                trigger OnAction()
                var
                    Engine: Codeunit ReportGenerationEngine;
                    PeriodStart: Date;
                begin
                    PeriodStart := CalcDate('<-' + Format(Rec.ReportFrequencyDays) + 'D>', Today());
                    Engine.GenerateReport(Rec.SubscriptionNo, PeriodStart, Today());
                end;
            }
            action(Deactivate)
            {
                ApplicationArea = All;
                Caption = 'Deactivate';
                ToolTip = 'Deactivate this subscription.';
                Image = Stop;
                Enabled = Rec.Active;

                trigger OnAction()
                begin
                    Rec.Active := false;
                    Rec.Modify(true);
                end;
            }
            action(Reactivate)
            {
                ApplicationArea = All;
                Caption = 'Reactivate';
                ToolTip = 'Reactivate this subscription.';
                Image = Start;
                Enabled = not Rec.Active;

                trigger OnAction()
                begin
                    Rec.Active := true;
                    Rec.RenewalDate := CalcDate('<+1Y>', Today());
                    Rec.Modify(true);
                end;
            }
        }
        area(Navigation)
        {
            action(ViewReports)
            {
                ApplicationArea = All;
                Caption = 'Reports';
                ToolTip = 'View all generated intelligence reports for this subscription.';
                Image = List;
                RunObject = Page "Intelligence Report List";
                RunPageLink = SubscriptionNo = field(SubscriptionNo);
            }
        }
        area(Promoted)
        {
            actionref(GenerateReport_Promoted; GenerateReport)
            {
            }
            actionref(ViewReports_Promoted; ViewReports)
            {
            }
        }
    }
}
