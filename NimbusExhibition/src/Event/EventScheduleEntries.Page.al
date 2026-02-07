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
                }
                field("Schedule Date"; Rec."Schedule Date")
                {
                    ApplicationArea = All;
                    Caption = 'Schedule Date';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    Caption = 'Start Time';
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    Caption = 'End Time';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                    Caption = 'Resource No.';
                }
            }
        }
    }
}
