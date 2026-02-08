namespace Nubimancy.PatronAuction.Patronage;

page 57002 "Patron Management Dashboard"
{
    Caption = 'Patron Management Dashboard';
    PageType = List;
    AboutTitle = 'About Patron Management';
    AboutText = 'Manage patron relationships including patronage levels, tier assignments, lifetime funding amounts, renewal dates, engagement scores, and retention risk. Cultivates ongoing support for conservation initiatives through meaningful patron relationships.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Customer;
    CardPageId = "Patron Profile Card";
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
                    ToolTip = 'Specifies the customer number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patron.';
                }
                field("Patronage Level"; Rec."Patronage Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current patronage level.';
                }
                field("Patronage Tier Code"; Rec."Patronage Tier Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patronage tier.';
                }
                field("Total Funding Amount"; Rec."Total Funding Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total lifetime funding amount.';
                }
                field("Patron Since"; Rec."Patron Since")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the customer became a patron.';
                }
                field("Next Renewal Date"; Rec."Next Renewal Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next renewal date.';
                }
                field("Engagement Score"; Rec."Engagement Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron engagement score.';
                }
                field("Retention Risk"; Rec."Retention Risk")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the retention risk indicator.';
                }
            }
        }
    }
}
