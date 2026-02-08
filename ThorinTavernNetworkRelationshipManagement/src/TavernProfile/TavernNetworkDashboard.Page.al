namespace Nubimancy.TavernNetwork.TavernProfile;

page 63004 "Tavern Network Dashboard"
{
    ApplicationArea = All;
    Caption = 'Tavern Network Dashboard';
    PageType = List;
    AboutTitle = 'About Tavern Network Dashboard';
    AboutText = 'Monitor tavern network performance with visual indicators for partnership levels. Track satisfaction ratings, barrel volumes, delivery dates, and clientele demographics across all taverns.';
    SourceTable = Customer;
    SourceTableView = where("Is Tavern" = const(true));
    UsageCategory = ReportsAndAnalysis;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tavern customer number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the tavern.';
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where the tavern is located.';
                }
                field("Partnership Level"; Rec."Partnership Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the partnership tier level for this tavern.';
                    StyleExpr = PartnershipStyle;
                }
                field("Tavern Satisfaction Rating"; Rec."Tavern Satisfaction Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average satisfaction rating for this tavern.';
                }
                field("Annual Barrel Volume"; Rec."Annual Barrel Volume")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of barrels delivered in the past 12 months.';
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the most recent ale delivery.';
                }
                field("Clientele Demographic"; Rec."Clientele Demographic")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary clientele demographic of this tavern.';
                }
                field("Tap Count"; Rec."Tap Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of ale taps available at the tavern.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(OpenTavernCard)
            {
                ApplicationArea = All;
                Caption = 'Open Tavern Card';
                Image = CustomerList;
                RunObject = page "Tavern Profile Card";
                RunPageLink = "No." = field("No.");
                ToolTip = 'Open the detailed tavern profile card.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetPartnershipStyle();
    end;

    var
        PartnershipStyle: Text;

    local procedure SetPartnershipStyle()
    begin
        case Rec."Partnership Level" of
            Rec."Partnership Level"::Premium:
                PartnershipStyle := 'Favorable';
            Rec."Partnership Level"::Curated:
                PartnershipStyle := 'Ambiguous';
            Rec."Partnership Level"::Basic:
                PartnershipStyle := 'Subordinate';
            else
                PartnershipStyle := 'Standard';
        end;
    end;
}
