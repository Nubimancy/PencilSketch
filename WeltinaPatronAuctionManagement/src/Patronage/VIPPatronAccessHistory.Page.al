namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// List page showing a patron's full VIP access event history — all events they have been
/// registered for, including the access tier held at registration and whether they attended.
///
/// This page is also used as the attendee list when launched from VIPAccessEventList (filtered
/// by EventNo) so it doubles as both a patron-centric and event-centric attendee view.
/// </summary>
page 57056 VIPPatronAccessHistory
{
    Caption = 'VIP Patron Access History';
    PageType = List;
    AboutTitle = 'About VIP Patron Access History';
    AboutText = 'This page shows the history of VIP access events a patron has been registered for. Use it to review which exclusive experiences a patron has attended and their access tier at the time of each registration.';
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = None;
    SourceTable = VIPEventAttendee;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(History)
            {
                field(EventNo; Rec.EventNo)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the VIP access event number.';
                }
                field(EventType; EventTypeText)
                {
                    Caption = 'Event Type';
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the type of VIP experience.';
                }
                field(EventDate; EventDateValue)
                {
                    Caption = 'Event Date';
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the event took place.';
                }
                field(MinAccessTier; MinTierValue)
                {
                    Caption = 'Min. Access Tier';
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the minimum tier required for the event.';
                }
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
                    ToolTip = 'Specifies the patron access tier at the time of registration.';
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
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        AccessEvent: Record VIPAccessEvent;
    begin
        if AccessEvent.Get(Rec.EventNo) then begin
            EventTypeText := AccessEvent.EventType;
            EventDateValue := AccessEvent.EventDate;
            MinTierValue := AccessEvent.MinAccessTier;
        end else begin
            Clear(EventTypeText);
            Clear(EventDateValue);
            Clear(MinTierValue);
        end;
    end;

    var
        EventTypeText: Text[100];
        EventDateValue: Date;
        MinTierValue: Enum PatronAccessTier;
}
