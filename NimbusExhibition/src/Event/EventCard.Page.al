namespace Nubimancy.Exhibition.Event;

page 82011 "Event Card"
{
    ApplicationArea = All;
    Caption = 'Event Card';
    PageType = Card;
    AboutTitle = 'About Event';
    AboutText = 'View and edit detailed information for an event. Manage event details, dates, location, capacity, registrations, and organizer information. Navigate related records using the navigation pane.';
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
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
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
            }

            group(Details)
            {
                Caption = 'Details';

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
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    Caption = 'City Code';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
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
                field("Organizer Contact No."; Rec."Organizer Contact No.")
                {
                    ApplicationArea = All;
                    Caption = 'Organizer Contact No.';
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
