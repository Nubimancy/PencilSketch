namespace Nubimancy.TavernNetwork.TavernProfile;

page 63001 "Tavern Profile Card"
{
    ApplicationArea = All;
    Caption = 'Tavern Profile Card';
    PageType = Card;
    AboutTitle = 'About Tavern Profile';
    AboutText = 'Manage tavern details including partnership level, clientele demographics, cultural context, storage capacity, ale preferences, satisfaction ratings, and customer feedback.';
    SourceTable = Customer;
    SourceTableView = where("Is Tavern" = const(true));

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
                    ToolTip = 'Specifies the tavern customer number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the tavern.';
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the address of the tavern.';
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
                }
                field("Partnership Start Date"; Rec."Partnership Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this tavern entered a partnership with Port & Pour.';
                }
                field("Is Tavern"; Rec."Is Tavern")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this customer is a tavern in the distribution network.';
                }
            }
            group(TavernProfile)
            {
                Caption = 'Tavern Profile';

                field("Clientele Demographic"; Rec."Clientele Demographic")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary clientele demographic of this tavern.';
                }
                field("Cultural Context"; Rec."Cultural Context")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural context of the tavern district or neighborhood.';
                }
                field("Storage Capacity"; Rec."Storage Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of barrels the tavern can store.';
                }
                field("Tap Count"; Rec."Tap Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of ale taps available at the tavern.';
                }
            }
            group(Performance)
            {
                Caption = 'Performance';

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
                    ToolTip = 'Specifies the date of the most recent ale delivery to this tavern.';
                }
            }
            part(AlePreferences; "Tavern Ale Preference Subpage")
            {
                ApplicationArea = All;
                Caption = 'Ale Preferences';
                SubPageLink = "Customer No." = field("No.");
            }
            part(Feedback; "Tavern Feedback Subpage")
            {
                ApplicationArea = All;
                Caption = 'Recent Feedback';
                SubPageLink = "Customer No." = field("No.");
            }
        }
    }
}
