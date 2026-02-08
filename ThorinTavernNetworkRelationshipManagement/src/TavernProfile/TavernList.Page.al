namespace Nubimancy.TavernNetwork.TavernProfile;

page 63000 "Tavern List"
{
    ApplicationArea = All;
    Caption = 'Tavern List';
    PageType = List;
    AboutTitle = 'About Tavern Network';
    AboutText = 'View taverns in Thorin''s distribution network with partnership levels, clientele demographics, storage capacity, tap counts, satisfaction ratings, and annual barrel volumes.';
    SourceTable = Customer;
    SourceTableView = where("Is Tavern" = const(true));
    UsageCategory = Lists;
    CardPageId = "Tavern Profile Card";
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
                field("Storage Capacity"; Rec."Storage Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of barrels the tavern can store.';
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
            }
        }
    }
}
