namespace Nubimancy.Exhibition.Event;

page 82013 "Event Schedule Entries"
{
    ApplicationArea = All;
    Caption = 'Event Schedule Entries';
    PageType = ListPart;
    SourceTable = "Event Schedule Entry";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Caption = 'Entry No.';
                    ToolTip = 'Specifies the unique identifier for the schedule entry.';
                }
                field("Schedule Date"; Rec."Schedule Date")
                {
                    ApplicationArea = All;
                    Caption = 'Schedule Date';
                    ToolTip = 'Specifies the date of the scheduled activity.';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    Caption = 'Start Time';
                    ToolTip = 'Specifies the start time of the scheduled activity.';
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    Caption = 'End Time';
                    ToolTip = 'Specifies the end time of the scheduled activity.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the scheduled activity.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for the scheduled activity.';
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                    Caption = 'Resource No.';
                    ToolTip = 'Specifies the resource assigned to this scheduled activity.';
                }
            }
        }
    }
}
