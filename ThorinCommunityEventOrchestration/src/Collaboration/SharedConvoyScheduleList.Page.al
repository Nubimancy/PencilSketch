namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

page 64011 "Shared Convoy Schedule List"
{
    Caption = 'Shared Convoy Schedules';
    PageType = List;
    AboutTitle = 'About Shared Convoy Schedules';
    AboutText = 'View shared convoy schedules between Thorin and Bran operations. Monitor routes, departure dates, arrival times, costs, and convoy status for cross-hero logistics.';
    SourceTable = "Shared Convoy Schedule";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Shared Convoy Coordinator";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Convoy No."; Rec."Convoy No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the convoy number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                }
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin.';
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination.';
                }
                field("Departure Date"; Rec."Departure Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the departure date.';
                }
                field("Expected Arrival Date"; Rec."Expected Arrival Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies expected arrival.';
                }
                field("Total Convoy Cost"; Rec."Total Convoy Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost.';
                }
            }
        }
    }
}
