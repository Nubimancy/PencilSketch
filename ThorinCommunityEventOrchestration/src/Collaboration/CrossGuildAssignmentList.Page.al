namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

page 64013 "Cross-Guild Assignment List"
{
    Caption = 'Cross-Guild Assignments';
    PageType = List;
    AboutTitle = 'About Cross-Guild Assignments';
    AboutText = 'Track guild member assignments for shared convoys between Thorin Alebound Couriers and Bran Caravan Captains. View convoy assignments, route segments, and performance ratings.';
    SourceTable = "Cross-Guild Assignment";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Assignment No."; Rec."Assignment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assignment number.';
                }
                field("Convoy No."; Rec."Convoy No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the convoy.';
                }
                field("Alebound Courier Code"; Rec."Alebound Courier Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the courier code.';
                }
                field("Alebound Courier Name"; Rec."Alebound Courier Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the courier name.';
                }
                field("Caravan Captain Code"; Rec."Caravan Captain Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the captain code.';
                }
                field("Caravan Captain Name"; Rec."Caravan Captain Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the captain name.';
                }
                field("Assignment Date"; Rec."Assignment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assignment date.';
                }
                field("Route Segment"; Rec."Route Segment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route segment.';
                }
                field("Performance Rating"; Rec."Performance Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the performance rating.';
                }
            }
        }
    }
}
