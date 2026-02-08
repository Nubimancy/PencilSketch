namespace Nubimancy.TavernNetwork.Foundation;

page 63003 "Tavern Ale Preference List"
{
    Caption = 'Tavern Ale Preferences';
    PageType = List;
    AboutTitle = 'About Tavern Ale Preferences';
    AboutText = 'View tavern ale preferences including historical selections, recommendations, sales volumes, customer ratings, and seasonal availability for tavern network curation.';
    SourceTable = "Tavern Ale Preference";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Preferences)
            {
                field("Tavern No."; Rec."Tavern No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer number of the tavern.';
                }
                field("Ale Item No."; Rec."Ale Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number of the ale.';
                }
                field("Preference Type"; Rec."Preference Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is historical, recommended, or current selection.';
                }
                field("Sales Volume (12 Months)"; Rec."Sales Volume (12 Months)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sales volume in the past 12 months.';
                }
                field("Average Rating"; Rec."Average Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average customer rating.';
                }
                field("Last Order Date"; Rec."Last Order Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this ale was last ordered.';
                }
                field("Recommendation Reason"; Rec."Recommendation Reason")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reason for recommending this ale.';
                }
                field("Seasonal"; Rec."Seasonal")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is a seasonal ale.';
                }
            }
        }
    }
}
