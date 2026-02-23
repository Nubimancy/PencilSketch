namespace Nubimancy.CaravanFestival.Intelligence;

page 52064 IntelligenceReportListPart
{
    ApplicationArea = All;
    Caption = 'Intelligence Reports';
    PageType = ListPart;
    SourceTable = "Intelligence Report";
    AboutTitle = 'About Generated Reports';
    AboutText = 'Shows all intelligence reports generated for the selected subscription.';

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
                field(GeneratedDate; Rec.GeneratedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the generation date.';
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
                field(Delivered; Rec.Delivered)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the report was delivered.';
                }
                field(OpportunityCount; Rec.OpportunityCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opportunity count.';
                }
            }
        }
    }
}
