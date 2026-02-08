namespace Nubimancy.Exhibition.Event;

page 82010 "Event List"
{
    ApplicationArea = All;
    Caption = 'Event List';
    PageType = List;
    AboutTitle = 'About Events';
    AboutText = 'View and manage events. Use filters to find events by status, type, dates, location, or capacity and drill down for details.';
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
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                }
                field("Event Status"; Rec."Event Status")
                {
                    ApplicationArea = All;
                    Caption = 'Event Status';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ApplicationArea = All;
                    Caption = 'Event Type';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Caption = 'Start Date';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Caption = 'End Date';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    Caption = 'Capacity';
                }
                field("Current Registrations"; Rec."Current Registrations")
                {
                    ApplicationArea = All;
                    Caption = 'Current Registrations';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    Caption = 'City Code';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                }
            }
        }
    }
}
