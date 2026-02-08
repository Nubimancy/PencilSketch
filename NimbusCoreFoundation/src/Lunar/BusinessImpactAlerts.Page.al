namespace Nubimancy.CoreFoundation.Lunar;

page 80040 "Business Impact Alerts"
{
    ApplicationArea = All;
    Caption = 'Business Impact Alerts';
    Editable = false;
    PageType = List;
    AboutTitle = 'About Business Impact Alerts';
    AboutText = 'View and manage business impact alerts based on lunar cycles. Use filters to find alerts by date, impact type, or severity. Acknowledge alerts and generate new alerts for current lunar conditions.';
    SourceTable = "Business Impact Alert";
    SourceTableView = sorting("Alert Date") order(descending);
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Alert Date"; Rec."Alert Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the alert date.';
                }
                field("Impact Type"; Rec."Impact Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the impact type.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the severity.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the alert description.';
                }
                field("Silvara Phase"; Rec."Silvara Phase")
                {
                    ApplicationArea = All;
                }
                field("Coprus Phase"; Rec."Coprus Phase")
                {
                    ApplicationArea = All;
                }
                field(Acknowledged; Rec.Acknowledged)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether acknowledged.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Acknowledge)
            {
                ApplicationArea = All;
                Caption = 'Acknowledge';
                Image = Approve;
                ToolTip = 'Mark selected alerts as acknowledged.';

                trigger OnAction()
                begin
                    Rec.Acknowledged := true;
                    Rec.Modify();
                end;
            }
            action(GenerateAlerts)
            {
                ApplicationArea = All;
                Caption = 'Generate Alerts';
                Image = Refresh;
                ToolTip = 'Generate business impact alerts for today based on current lunar conditions.';

                trigger OnAction()
                var
                    BusinessImpactCalculator: Codeunit "Business Impact Calculator";
                begin
                    BusinessImpactCalculator.GenerateAlerts(Today());
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(AcknowledgeRef; Acknowledge) { }
            actionref(GenerateAlertsRef; GenerateAlerts) { }
        }
    }
}
