namespace Nubimancy.Exhibition.Event;

page 82012 "Registration List"
{
    ApplicationArea = All;
    Caption = 'Registration List';
    PageType = List;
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
                    ToolTip = 'Specifies the unique identifier for the registration entry.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Caption = 'Event No.';
                    ToolTip = 'Specifies the event number this registration belongs to.';
                }
                field("Participant Contact No."; Rec."Participant Contact No.")
                {
                    ApplicationArea = All;
                    Caption = 'Participant Contact No.';
                    ToolTip = 'Specifies the contact number of the participant.';
                }
                field("Participant Name"; Rec."Participant Name")
                {
                    ApplicationArea = All;
                    Caption = 'Participant Name';
                    ToolTip = 'Specifies the name of the participant.';
                }
                field("Registration Status"; Rec."Registration Status")
                {
                    ApplicationArea = All;
                    Caption = 'Registration Status';
                    ToolTip = 'Specifies the current status of the registration.';
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    Caption = 'Registration Date';
                    ToolTip = 'Specifies the date when the registration was created.';
                }
                field("Confirmed Date"; Rec."Confirmed Date")
                {
                    ApplicationArea = All;
                    Caption = 'Confirmed Date';
                    ToolTip = 'Specifies the date when the registration was confirmed.';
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
