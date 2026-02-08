namespace Nubimancy.AleQuality.Brewery;

page 62050 "Brewery Quality Scorecard"
{
    ApplicationArea = All;
    Caption = 'Brewery Quality Scorecard';
    PageType = List;
    AboutTitle = 'About Brewery Quality Scorecard';
    AboutText = 'Evaluate brewery vendor performance with quality trend scores, batch quality distribution, quality incident tracking, certification status, and trend analysis for supplier management.';
    SourceTable = "Brewery Quality Score";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewery vendor.';
                }
                field("Scoring Date"; Rec."Scoring Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scoring date.';
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period start.';
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period end.';
                }
                field("Total Batches"; Rec."Total Batches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total batches evaluated.';
                }
                field("Premium Batches"; Rec."Premium Batches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies premium batch count.';
                }
                field("Standard Batches"; Rec."Standard Batches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies standard batch count.';
                }
                field("Below Standard Batches"; Rec."Below Standard Batches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies below standard batch count.';
                }
                field("Rejected Batches"; Rec."Rejected Batches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies rejected batch count.';
                }
                field("Quality Trend Score %"; Rec."Quality Trend Score %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality trend score.';
                    StyleExpr = ScoreStyleExpr;
                }
                field("Certification Status"; Rec."Certification Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification status.';
                }
                field("Trend Direction"; Rec."Trend Direction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the trend direction.';
                }
                field("Quality Incidents"; Rec."Quality Incidents")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies quality incident count.';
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

    trigger OnAfterGetRecord()
    begin
        if Rec."Quality Trend Score %" >= 80 then
            ScoreStyleExpr := 'Favorable'
        else if Rec."Quality Trend Score %" >= 65 then
            ScoreStyleExpr := 'Ambiguous'
        else
            ScoreStyleExpr := 'Unfavorable';
    end;

    var
        ScoreStyleExpr: Text;
}
