namespace Nubimancy.PatronAuction.Reporting;

page 57040 "Impact Report Generator"
{
    Caption = 'Impact Report Generator';
    PageType = List;
    AboutTitle = 'About Impact Reports';
    AboutText = 'Generate impact reports for patrons showing their funding contributions, conservation programs supported, species populations impacted, and named program references. Demonstrates tangible conservation outcomes from patron support.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Impact Report";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Patron No."; Rec."Patron No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron.';
                }
                field("Patron Name"; Rec."Patron Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron name.';
                }
                field("Report Date"; Rec."Report Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the report date.';
                }
                field("Reporting Period Start"; Rec."Reporting Period Start")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period start.';
                }
                field("Reporting Period End"; Rec."Reporting Period End")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period end.';
                }
                field("Total Funding Contributed"; Rec."Total Funding Contributed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total funding contributed.';
                }
                field("Conservation Programs Supported"; Rec."Conservation Programs Supported")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies programs supported.';
                }
                field("Species Populations Impacted"; Rec."Species Populations Impacted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies species populations impacted.';
                }
                field("Impact Summary"; Rec."Impact Summary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the impact summary.';
                }
                field("Named Program Reference"; Rec."Named Program Reference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the named program reference.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateReport)
            {
                Caption = 'Generate Impact Report';
                ToolTip = 'Generates a new impact report for a patron.';
                ApplicationArea = All;
                Image = Report;

                trigger OnAction()
                var
                    ImpactCalculator: Codeunit "Patron Impact Calculator";
                    ImpactReportGeneratedMsg: Label 'Impact report generated successfully.';
                begin
                    ImpactCalculator.GenerateImpactReport(
                        Rec."Patron No.",
                        Rec."Reporting Period Start",
                        Rec."Reporting Period End");
                    Message(ImpactReportGeneratedMsg);
                end;
            }
        }
    }
}
