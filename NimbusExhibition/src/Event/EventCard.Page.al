namespace Nubimancy.Exhibition.Event;

page 82011 "Event Card"
{
    ApplicationArea = All;
    Caption = 'Event Card';
    PageType = Card;
    SourceTable = "Event Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                    ToolTip = 'Specifies additional description for the event.';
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
            }

            group(Details)
            {
                Caption = 'Details';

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
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    Caption = 'City Code';
                    ToolTip = 'Specifies the city where the event takes place.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location code for the event.';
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
                field("Organizer Contact No."; Rec."Organizer Contact No.")
                {
                    ApplicationArea = All;
                    Caption = 'Organizer Contact No.';
                    ToolTip = 'Specifies the contact number of the event organizer.';
                }
            }

            part(RegistrationList; "Registration List")
            {
                ApplicationArea = All;
                Caption = 'Registrations';
                SubPageLink = "Event No." = field("No.");
            }
        }
    }
}
