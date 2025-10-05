namespace Nimbus.Exhibition.Events;

using Nimbus.Exhibition.Events;
using Nimbus.Exhibition.Facilities;
using Nimbus.CoreFoundation.Cities.Management;

page 82011 EventCard
{
    Caption = 'Event Card';
    PageType = Card;
    SourceTable = Event;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event status.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event description.';
                    MultiLine = true;
                }
            }
            group(Scheduling)
            {
                Caption = 'Scheduling';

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
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies event duration.';
                }
                field(PrimaryFacilityCode; Rec.PrimaryFacilityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary facility for this event.';
                }
                field(HostCityCode; Rec.HostCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the host city.';
                }
            }
            group(Participants)
            {
                Caption = 'Participants';

                field(MaxParticipants; Rec.MaxParticipants)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies maximum number of participants.';
                }
                field(RegisteredParticipants; Rec.RegisteredParticipants)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies number of registered participants.';
                    Editable = false;
                }
                field(MinParticipants; Rec.MinParticipants)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies minimum number of participants.';
                }
                field(WaitlistEnabled; Rec.WaitlistEnabled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if waitlist is enabled.';
                }
            }
            group(Requirements)
            {
                Caption = 'Requirements';

                field(DifficultyLevel; Rec.DifficultyLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies difficulty level (0-10).';
                }
                field(MinimumSkillLevel; Rec.MinimumSkillLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies minimum skill level required (0-10).';
                }
                field(PrerequisiteEvents; Rec.PrerequisiteEvents)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies prerequisite event codes.';
                }
                field(SafetyRequirements; Rec.SafetyRequirements)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies safety requirements and protocols.';
                    MultiLine = true;
                }
                field(SpecialEquipmentNeeded; Rec.SpecialEquipmentNeeded)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies special equipment needed.';
                    MultiLine = true;
                }
            }
            group(Financial)
            {
                Caption = 'Financial';

                field(RegistrationFee; Rec.RegistrationFee)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies registration fee amount.';
                }
                field(PrizePool; Rec.PrizePool)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total prize pool.';
                }
                field(SponsorshipAmount; Rec.SponsorshipAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total sponsorship amount.';
                }
            }
            group(Management)
            {
                Caption = 'Management';

                field(OrganizerName; Rec.OrganizerName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the organizer name.';
                }
                field(ContactInformation; Rec.ContactInformation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies contact information.';
                }
                field(PubliclyVisible; Rec.PubliclyVisible)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if event is publicly visible.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the event is blocked.';
                }
                field(LastModifiedDateTime; Rec.LastModifiedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the record was last modified.';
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
    }
}
