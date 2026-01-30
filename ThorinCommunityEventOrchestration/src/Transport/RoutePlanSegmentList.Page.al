namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

page 64002 "Route Plan Segment List"
{
    Caption = 'Route Plan Segments';
    PageType = ListPart;
    SourceTable = "Route Plan Segment";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Segment No."; Rec."Segment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the segment number.';
                }
                field("Transport Mode Code"; Rec."Transport Mode Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transport mode.';
                }
                field("From Location Code"; Rec."From Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the starting location.';
                }
                field("To Location Code"; Rec."To Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ending location.';
                }
                field("Distance (Miles)"; Rec."Distance (Miles)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the distance.';
                }
                field("Duration (Days)"; Rec."Duration (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration.';
                }
                field(Cost; Rec.Cost)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost.';
                }
                field("Preservation Impact %"; Rec."Preservation Impact %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation impact.';
                }
                field("Climate Zone"; Rec."Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate zone.';
                }
            }
        }
    }
}
