namespace Nubimancy.PatronAuction.Patronage;

page 57001 "Patron Profile Card"
{
    Caption = 'Patron Profile Card';
    PageType = Card;
    AboutTitle = 'About Patron Profiles';
    AboutText = 'Detailed patron information including patronage tier, funding history, conservation preferences, recognition level, engagement metrics, and renewal tracking. Builds personalized relationships with supporters of conservation efforts.';
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = Customer;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron email address.';
                }
            }
            group(PatronProfile)
            {
                Caption = 'Patron Profile';

                field("Patronage Tier Code"; Rec."Patronage Tier Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patronage tier for this customer.';
                }
                field("Patronage Level"; Rec."Patronage Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current patronage level.';
                }
                field("Total Funding Amount"; Rec."Total Funding Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total lifetime funding amount.';
                }
                field("Patron Since"; Rec."Patron Since")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this customer first became a patron.';
                }
                field("Conservation Preferences"; Rec."Conservation Preferences")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron conservation interests.';
                }
                field("Recognition Level"; Rec."Recognition Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the public recognition level.';
                }
            }
            group(Engagement)
            {
                Caption = 'Engagement';

                field("Next Renewal Date"; Rec."Next Renewal Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next patronage renewal date.';
                }
                field("Engagement Score"; Rec."Engagement Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the calculated patron engagement score.';
                }
                field("Retention Risk"; Rec."Retention Risk")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the patron retention risk indicator.';
                }
            }
        }
    }
}
