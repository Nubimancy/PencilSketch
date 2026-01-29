namespace Nubimancy.Exhibition.Event;

page 82010 "Event List"
{
    ApplicationArea = All;
    Caption = 'Event List';
    PageType = List;
    SourceTable = "Event Header";
    UsageCategory = Lists;
    CardPageId = "Event Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                    ToolTip = 'Specifies the unique identifier for the event.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the event.';
                }
                field("Event Status"; Rec."Event Status")
                {
                    ApplicationArea = All;
                    Caption = 'Event Status';
                    ToolTip = 'Specifies the current status of the event.';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ApplicationArea = All;
                    Caption = 'Event Type';
                    ToolTip = 'Specifies the type of event.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Caption = 'Start Date';
                    ToolTip = 'Specifies the start date of the event.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Caption = 'End Date';
                    ToolTip = 'Specifies the end date of the event.';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    Caption = 'Capacity';
                    ToolTip = 'Specifies the maximum number of participants for the event.';
                }
                field("Current Registrations"; Rec."Current Registrations")
                {
                    ApplicationArea = All;
                    Caption = 'Current Registrations';
                    ToolTip = 'Specifies the current number of confirmed registrations for the event.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    Caption = 'City Code';
                    ToolTip = 'Specifies the city where the event takes place.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for the event.';
                }
            }
        }
    }
}
