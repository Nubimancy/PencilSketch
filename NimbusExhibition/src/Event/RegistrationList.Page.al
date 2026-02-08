namespace Nubimancy.Exhibition.Event;

page 82012 "Registration List"
{
    ApplicationArea = All;
    Caption = 'Registration List';
    PageType = List;
    AboutTitle = 'About Event Registrations';
    AboutText = 'View and manage event registrations. Use filters to find registrations by event, participant, status, or date. Confirm registrations or add participants to waitlists as needed.';
    SourceTable = "Registration Entry";
    UsageCategory = Lists;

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
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Caption = 'Event No.';
                }
                field("Participant Contact No."; Rec."Participant Contact No.")
                {
                    ApplicationArea = All;
                    Caption = 'Participant Contact No.';
                }
                field("Participant Name"; Rec."Participant Name")
                {
                    ApplicationArea = All;
                    Caption = 'Participant Name';
                }
                field("Registration Status"; Rec."Registration Status")
                {
                    ApplicationArea = All;
                    Caption = 'Registration Status';
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    Caption = 'Registration Date';
                }
                field("Confirmed Date"; Rec."Confirmed Date")
                {
                    ApplicationArea = All;
                    Caption = 'Confirmed Date';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    Caption = 'Notes';
                    ToolTip = 'Specifies additional notes for the registration.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ConfirmRegistration)
            {
                ApplicationArea = All;
                Caption = 'Confirm Registration';
                ToolTip = 'Confirms the selected registration or adds it to the waitlist if the event is at capacity.';
                Image = Confirm;

                trigger OnAction()
                var
                    EventManagement: Codeunit "Event Management";
                begin
                    EventManagement.ConfirmRegistration(Rec);
                end;
            }
        }
    }
}
