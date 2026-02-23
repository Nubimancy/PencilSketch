namespace Nubimancy.CaravanFestival.Intelligence;

page 52061 IntelligenceSubscriptionList
{
    ApplicationArea = All;
    Caption = 'Intelligence Subscriptions';
    PageType = List;
    SourceTable = "Intelligence Subscription";
    CardPageId = "Intelligence Subscription Card";
    AboutTitle = 'About Intelligence Subscriptions';
    AboutText = 'Browse and manage all client intelligence subscriptions. Filter by tier and active status to manage renewals and report generation.';

    layout
    {
        area(Content)
        {
            repeater(SubscriptionLines)
            {
                field(SubscriptionNo; Rec.SubscriptionNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subscription number.';
                }
                field(ClientNo; Rec.ClientNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the client.';
                }
                field(SubscriptionTier; Rec.SubscriptionTier)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subscription tier.';
                }
                field(TerritoryCoverage; Rec.TerritoryCoverage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the territory coverage.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this subscription is active.';
                }
                field(MonthlyFee; Rec.MonthlyFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the monthly fee.';
                }
                field(StartDate; Rec.StartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date.';
                }
                field(RenewalDate; Rec.RenewalDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the renewal date.';
                }
                field(LastReportDate; Rec.LastReportDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last report date.';
                }
                field(ReportFrequencyDays; Rec.ReportFrequencyDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the report frequency in days.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(NewSubscription)
            {
                ApplicationArea = All;
                Caption = 'New Subscription';
                ToolTip = 'Create a new intelligence subscription for a client.';
                Image = New;
                RunObject = Page "Intelligence Subscription Card";
                RunPageMode = Create;
            }
            action(GenerateDueReports)
            {
                ApplicationArea = All;
                Caption = 'Generate Due Reports';
                ToolTip = 'Generate intelligence reports for all active subscriptions that are due.';
                Image = Report;

                trigger OnAction()
                var
                    Engine: Codeunit ReportGenerationEngine;
                begin
                    Engine.GenerateDueReports();
                end;
            }
        }
        area(Promoted)
        {
            actionref(NewSubscription_Promoted; NewSubscription)
            {
            }
            actionref(GenerateDueReports_Promoted; GenerateDueReports)
            {
            }
        }
    }
}
