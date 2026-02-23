namespace Nubimancy.CaravanFestival.Intelligence;

page 52062 IntelligenceReportCard
{
    ApplicationArea = All;
    Caption = 'Intelligence Report Card';
    PageType = Card;
    SourceTable = "Intelligence Report";
    AboutTitle = 'About Intelligence Reports';
    AboutText = 'View a generated intelligence report. Reports consolidate route difficulty, market analysis, competitor, and cultural data for the subscriber''s territory and delivery period.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(ReportNo; Rec.ReportNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the report number.';
                    Editable = false;
                }
                field(SubscriptionNo; Rec.SubscriptionNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the associated subscription.';
                }
                field(GeneratedDate; Rec.GeneratedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this report was generated.';
                    Editable = false;
                }
                field(Delivered; Rec.Delivered)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the report has been delivered.';
                }
                field(DeliveredDate; Rec.DeliveredDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the report was delivered.';
                }
            }
            group(Period)
            {
                Caption = 'Report Period';

                field(ReportPeriodStart; Rec.ReportPeriodStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period start date.';
                }
                field(ReportPeriodEnd; Rec.ReportPeriodEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period end date.';
                }
            }
            group(Coverage)
            {
                Caption = 'Coverage Summary';

                field(CitiesCovered; Rec.CitiesCovered)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cities covered by this report.';
                    MultiLine = true;
                }
                field(RoutesCovered; Rec.RoutesCovered)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the routes covered by this report.';
                    MultiLine = true;
                }
                field(OpportunityCount; Rec.OpportunityCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of trade opportunities identified.';
                    Editable = false;
                }
                field(CompetitorCount; Rec.CompetitorCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of competitors tracked.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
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
            action(MarkDelivered)
            {
                ApplicationArea = All;
                Caption = 'Mark as Delivered';
                ToolTip = 'Mark this report as delivered to the subscriber.';
                Image = Approve;
                Enabled = not Rec.Delivered;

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
