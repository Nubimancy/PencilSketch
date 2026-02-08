namespace Nubimancy.Exhibition.CRM;

using Nubimancy.Exhibition.Setup;
using Nubimancy.Exhibition.Event;
using Microsoft.CRM.Contact;

page 82060 "CRM Dashboard"
{
    ApplicationArea = All;
    Caption = 'CRM Dashboard';
    PageType = Card;
    AboutTitle = 'About CRM Dashboard';
    AboutText = 'View customer relationship metrics and patron classifications. Monitor contact counts by tier, event metrics, and active registrations. Use actions to recalculate tiers and generate patron reports.';

    layout
    {
        area(Content)
        {
            group(Overview)
            {
                Caption = 'Overview';

                field(TotalContacts; TotalContacts)
                {
                    ApplicationArea = All;
                    Caption = 'Total Contacts';
                    ToolTip = 'Specifies the total number of contacts in the system.';
                    Editable = false;
                }
                field(PlatinumCount; PlatinumCount)
                {
                    ApplicationArea = All;
                    Caption = 'Platinum Tier';
                    ToolTip = 'Specifies the number of contacts at Platinum tier.';
                    Editable = false;
                }
                field(GoldCount; GoldCount)
                {
                    ApplicationArea = All;
                    Caption = 'Gold Tier';
                    ToolTip = 'Specifies the number of contacts at Gold tier.';
                    Editable = false;
                }
                field(SilverCount; SilverCount)
                {
                    ApplicationArea = All;
                    Caption = 'Silver Tier';
                    ToolTip = 'Specifies the number of contacts at Silver tier.';
                    Editable = false;
                }
            }

            group(EventMetrics)
            {
                Caption = 'Event Metrics';

                field(TotalEvents; TotalEvents)
                {
                    ApplicationArea = All;
                    Caption = 'Total Events';
                    ToolTip = 'Specifies the total number of events.';
                    Editable = false;
                }
                field(ActiveRegistrations; ActiveRegistrations)
                {
                    ApplicationArea = All;
                    Caption = 'Active Registrations';
                    ToolTip = 'Specifies the number of confirmed registrations.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RecalculateTiers)
            {
                ApplicationArea = All;
                Caption = 'Recalculate All Tiers';
                ToolTip = 'Recalculates the relationship tier for all contacts.';
                Image = Refresh;

                trigger OnAction()
                var
                    Contact: Record Contact;
                    CRMManager: Codeunit "CRM Manager";
                begin
                    if Contact.FindSet() then
                        repeat
                            CRMManager.UpdatePatronClassification(Contact."No.");
                        until Contact.Next() = 0;
                    Message(TiersRecalculatedMsg);
                end;
            }
            action(PatronReport)
            {
                ApplicationArea = All;
                Caption = 'Generate Patron Report';
                ToolTip = 'Generates a summary report of patron classifications and tiers.';
                Image = Report;

                trigger OnAction()
                begin
                    Message(PatronReportMsg);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(RecalculateTiers_Promoted; RecalculateTiers) { }
                actionref(PatronReport_Promoted; PatronReport) { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        RefreshMetrics();
    end;

    local procedure RefreshMetrics()
    var
        Contact: Record Contact;
        EventHeader: Record "Event Header";
        RegistrationEntry: Record "Registration Entry";
    begin
        TotalContacts := Contact.Count();

        Contact.SetRange("Relationship Tier", Contact."Relationship Tier"::Platinum);
        PlatinumCount := Contact.Count();

        Contact.SetRange("Relationship Tier", Contact."Relationship Tier"::Gold);
        GoldCount := Contact.Count();

        Contact.SetRange("Relationship Tier", Contact."Relationship Tier"::Silver);
        SilverCount := Contact.Count();

        TotalEvents := EventHeader.Count();

        RegistrationEntry.SetRange("Registration Status", RegistrationEntry."Registration Status"::Confirmed);
        ActiveRegistrations := RegistrationEntry.Count();
    end;

    var
        TotalContacts: Integer;
        PlatinumCount: Integer;
        GoldCount: Integer;
        SilverCount: Integer;
        TotalEvents: Integer;
        ActiveRegistrations: Integer;
        TiersRecalculatedMsg: Label 'All contact tiers have been recalculated.';
        PatronReportMsg: Label 'Patron report generation is not yet implemented.';
}
