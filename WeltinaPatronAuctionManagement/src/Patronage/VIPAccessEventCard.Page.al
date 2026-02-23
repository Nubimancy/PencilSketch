namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Card page for creating and managing a single VIP access event.
/// Shows event details, the minimum patron access tier required, optional sponsorship linkage,
/// and the embedded list of registered attendees.
///
/// The Register Patron action calls PatronAccessChecker.RegisterPatron() which validates
/// tier eligibility before creating a VIPEventAttendee record.
/// </summary>
page 57053 VIPAccessEventCard
{
    Caption = 'VIP Access Event';
    PageType = Card;
    AboutTitle = 'About VIP Access Events';
    AboutText = 'VIP Access Events are exclusive patron experiences such as private preserve tours, research briefings, and enclosure naming ceremonies. The minimum access tier controls which patrons are eligible to register. PatronAccessChecker validates a patron''s level against this requirement before confirming registration.';
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = None;
    SourceTable = VIPAccessEvent;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(EventNo; Rec.EventNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique event number.';
                }
                field(EventType; Rec.EventType)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the type of VIP experience (e.g., Research Briefing, Private Tour, Naming Ceremony).';
                }
                field(EventDate; Rec.EventDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date this VIP event takes place.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the current status of the event.';
                }
                field(MinAccessTier; Rec.MinAccessTier)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the minimum patron access tier required to register. PatronAccessChecker enforces this before registration.';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the maximum number of patrons who may attend. Set to 0 for unlimited.';
                }
                field(RegistrationCount; Rec.RegistrationCount)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the number of patrons currently registered.';
                }
            }
            group(Programme)
            {
                Caption = 'Programme';

                field(Description; Rec.Description)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies a full description of the VIP experience offered at this event.';
                }
                field(SponsorshipNo; Rec.SponsorshipNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the named enclosure sponsorship this event is linked to (optional — used for naming ceremonies tied to a specific sponsorship).';
                }
            }
            part(Attendees; VIPEventAttendeeSubpage)
            {
                Caption = 'Registered Patrons';
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = EventNo = field(EventNo);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RegisterPatron)
            {
                Caption = 'Register Patron';
                ToolTip = 'Register a patron for this VIP event. PatronAccessChecker will verify the patron meets the minimum access tier before creating the registration.';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = AddAction;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Customer: Record Customer;
                    AccessChecker: Codeunit PatronAccessChecker;
                    PatronNo: Code[20];
                begin
                    if Page.RunModal(0, Customer) = Action::LookupOK then begin
                        PatronNo := Customer."No.";
                        AccessChecker.RegisterPatron(Rec, PatronNo);
                        CurrPage.Attendees.Page.Update(false);
                        Message(RegisteredMsg, PatronNo, Rec.EventNo);
                    end;
                end;
            }
            action(MarkAttended)
            {
                Caption = 'Mark All as Attended';
                ToolTip = 'Marks all registered patrons as having attended this event.';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Approve;

                trigger OnAction()
                var
                    Attendee: Record VIPEventAttendee;
                    MarkedCount: Integer;
                begin
                    Attendee.SetRange(EventNo, Rec.EventNo);
                    Attendee.SetRange(Attended, false);
                    if Attendee.FindSet(true) then
                        repeat
                            Attendee.Attended := true;
                            Attendee.Modify(true);
                            MarkedCount += 1;
                        until Attendee.Next() = 0;
                    if MarkedCount > 0 then
                        Message(MarkedAttendedMsg, MarkedCount, Rec.EventNo)
                    else
                        Message(NoneToMarkMsg);
                end;
            }
            action(CloseEvent)
            {
                Caption = 'Close Event';
                ToolTip = 'Closes this VIP access event so that no further patron registrations are accepted.';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = Stop;

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Closed then begin
                        Message(AlreadyClosedMsg, Rec.EventNo);
                        exit;
                    end;
                    if not Confirm(CloseConfirmQst, false, Rec.EventNo) then
                        exit;
                    Rec.Status := Rec.Status::Closed;
                    Rec.Modify(true);
                end;
            }
        }
    }

    var
        RegisteredMsg: Label 'Patron %1 has been successfully registered for VIP Access Event %2.', Comment = '%1 = patron no., %2 = event no.';
        MarkedAttendedMsg: Label '%1 patron(s) have been marked as attended for event %2.', Comment = '%1 = count, %2 = event no.';
        NoneToMarkMsg: Label 'No unattended registrations found for this event.';
        AlreadyClosedMsg: Label 'VIP Access Event %1 is already closed.', Comment = '%1 = event no.';
        CloseConfirmQst: Label 'Are you sure you want to close VIP Access Event %1? No further patron registrations will be accepted.', Comment = '%1 = event no.';
}
