namespace Nubimancy.CaravanFestival.Intelligence;

page 52063 IntelligenceReportList
{
    ApplicationArea = All;
    Caption = 'Intelligence Reports';
    PageType = List;
    SourceTable = "Intelligence Report";
    CardPageId = "Intelligence Report Card";
    AboutTitle = 'About Intelligence Reports';
    AboutText = 'Browse all generated intelligence reports. Reports are generated per subscription and cover route profitability, market analysis, competitor tracking, and trade opportunities for the subscribed territory.';

    layout
    {
        area(Content)
        {
            repeater(ReportLines)
            {
                field(ReportNo; Rec.ReportNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the report number.';
                }
                field(SubscriptionNo; Rec.SubscriptionNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the subscription.';
                }
                field(ReportPeriodStart; Rec.ReportPeriodStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period start.';
                }
                field(ReportPeriodEnd; Rec.ReportPeriodEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period end.';
                }
                field(GeneratedDate; Rec.GeneratedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the generation date.';
                }
                field(Delivered; Rec.Delivered)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the report was delivered.';
                }
                field(DeliveredDate; Rec.DeliveredDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery date.';
                }
                field(OpportunityCount; Rec.OpportunityCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the trade opportunity count.';
                }
                field(CompetitorCount; Rec.CompetitorCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the competitor count.';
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
            action(MarkDelivered)
            {
                ApplicationArea = All;
                Caption = 'Mark as Delivered';
                ToolTip = 'Mark the selected report as delivered.';
                Image = Approve;

                trigger OnAction()
                var
                    Engine: Codeunit ReportGenerationEngine;
                begin
                    Engine.MarkDelivered(Rec.ReportNo);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(MarkDelivered_Promoted; MarkDelivered)
            {
            }
        }
    }
}
