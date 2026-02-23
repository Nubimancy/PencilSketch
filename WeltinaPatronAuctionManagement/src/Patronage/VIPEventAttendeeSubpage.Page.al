namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Subpage listing all patron registrations for a single VIP access event.
/// Embedded in VIPAccessEventCard as the "Registered Patrons" FastTab.
/// Shows the patron, their access tier at registration time, registration date, and attendance status.
/// </summary>
page 57054 VIPEventAttendeeSubpage
{
    Caption = 'Registered Patrons';
    PageType = ListPart;
    ApplicationArea = 'Nubimancy-Conservation';
    SourceTable = VIPEventAttendee;

    layout
    {
        area(Content)
        {
            repeater(Attendees)
            {
                field(PatronNo; Rec.PatronNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the patron number.';
                }
                field(PatronName; Rec.PatronName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the patron name.';
                }
                field(AccessTierAtRegistration; Rec.AccessTierAtRegistration)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the patron access tier that was in effect when the registration was created.';
                }
                field(RegisteredDate; Rec.RegisteredDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the patron registered.';
                }
                field(Attended; Rec.Attended)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether the patron attended the event.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies any additional notes for this patron registration.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ToggleAttended)
            {
                Caption = 'Toggle Attended';
                ToolTip = 'Marks the selected patron as attended or not attended.';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Approval;

                trigger OnAction()
                begin
                    Rec.Attended := not Rec.Attended;
                    Rec.Modify(true);
                end;
            }
        }
    }
}
