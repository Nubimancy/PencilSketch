namespace Nubimancy.TavernNetwork.TavernProfile;

page 63002 "Tavern Ale Preference Subpage"
{
    ApplicationArea = All;
    Caption = 'Tavern Ale Preferences';
    PageType = ListPart;
    SourceTable = "Tavern Ale Preference";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ale item number.';
                }
                field("Preference Type"; Rec."Preference Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is a historical preference, recommendation, or exclusion.';
                }
                field("Sales Velocity"; Rec."Sales Velocity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average barrels sold per month for this ale.';
                }
                field("Cultural Alignment Score"; Rec."Cultural Alignment Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how well this ale aligns with the tavern clientele and cultural context.';
                }
                field("Customer Rating"; Rec."Customer Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tavern owner rating for this ale.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season this preference applies to.';
                }
            }
        }
    }
}
