namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// List page for browsing and managing all VIP access events.
/// Enables conservation managers to view upcoming exclusive experiences, their tier requirements,
/// capacity, and registration counts. Drills down to VIPAccessEventCard for detail management.
/// </summary>
page 57055 VIPAccessEventList
{
    Caption = 'VIP Access Events';
    PageType = List;
    AboutTitle = 'About VIP Access Events';
    AboutText = 'This page lists all exclusive patron experiences offered by Weltina''s Haven Wildlife Preserve. Each event specifies a minimum patron access tier, controlling which patronage levels are eligible to attend. Use Register Patron on the card to add qualified patrons.';
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;
    SourceTable = VIPAccessEvent;
    CardPageId = VIPAccessEventCard;

    layout
    {
        area(Content)
        {
            repeater(Events)
            {
                field(EventNo; Rec.EventNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique event number.';
                }
                field(EventType; Rec.EventType)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the type of exclusive experience.';
                }
                field(EventDate; Rec.EventDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the event takes place.';
                }
                field(MinAccessTier; Rec.MinAccessTier)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the minimum patron access tier required for this event.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the current status of the event.';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the maximum attendee capacity (0 = unlimited).';
                }
                field(RegistrationCount; Rec.RegistrationCount)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the current number of registered patrons.';
                }
                field(SponsorshipNo; Rec.SponsorshipNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies any linked named enclosure sponsorship.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ViewAttendees)
            {
                Caption = 'View Attendees';
                ToolTip = 'Opens the registered patron list for the selected VIP access event.';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Members;
                RunObject = page VIPPatronAccessHistory;
                RunPageLink = EventNo = field(EventNo);
            }
        }
        area(Processing)
        {
            action(OpenEvent)
            {
                Caption = 'Open for Registration';
                ToolTip = 'Sets the selected event to Open so that patrons can be registered.';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Start;

                trigger OnAction()
                begin
                    if Rec.Status <> Rec.Status::Planned then begin
                        Message(NotPlannedMsg, Rec.EventNo, Rec.Status);
                        exit;
                    end;
                    Rec.Status := Rec.Status::Open;
                    Rec.Modify(true);
                end;
            }
        }
    }

    var
        NotPlannedMsg: Label 'VIP Access Event %1 is not in Planned status (current: %2). Only Planned events can be opened for registration.', Comment = '%1 = event no., %2 = current status';
}
