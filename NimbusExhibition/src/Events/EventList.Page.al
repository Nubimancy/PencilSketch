namespace Nimbus.Exhibition.Events;

using Nimbus.Exhibition.Events;

page 82010 EventList
{
    Caption = 'Events';
    PageType = List;
    SourceTable = Event;
    CardPageId = EventCard;
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event name.';
                }
                field(EventType; Rec.EventType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of event.';
                }
                field(StartDateTime; Rec.StartDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the event starts.';
                }
                field(EndDateTime; Rec.EndDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the event ends.';
                }
                field(MaxParticipants; Rec.MaxParticipants)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies maximum number of participants.';
                }
                field(RegisteredParticipants; Rec.RegisteredParticipants)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies number of registered participants.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event status.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Registrations)
            {
                ApplicationArea = All;
                Caption = 'Registrations';
                Image = Entries;
                RunObject = page EventRegistrationList;
                RunPageLink = EventNo = field(No);
                ToolTip = 'View registrations for this event.';
            }
            action(FacilitySchedule)
            {
                ApplicationArea = All;
                Caption = 'Facility Schedule';
                Image = Calendar;
                RunObject = page FacilityScheduleList;
                RunPageLink = EventNo = field(No);
                ToolTip = 'View facility bookings for this event.';
            }
        }
        area(Navigation)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Image = Statistics;
                ToolTip = 'View statistics for this event.';
            }
        }
    }
}
