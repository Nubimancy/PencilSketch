namespace Nimbus.Exhibition.Scheduling;

using Nimbus.Exhibition.Scheduling;

page 82050 FacilityScheduleList
{
    Caption = 'Facility Schedule';
    PageType = List;
    SourceTable = FacilitySchedule;
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(EntryNo; Rec.EntryNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field(FacilityCode; Rec.FacilityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the facility code.';
                }
                field(EventNo; Rec.EventNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event number.';
                }
                field(StartDateTime; Rec.StartDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date and time.';
                }
                field(EndDateTime; Rec.EndDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date and time.';
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration.';
                }
                field(BookingType; Rec.BookingType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the booking type.';
                }
                field(BookedBy; Rec.BookedBy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who booked the facility.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the booking status.';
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
            action(Confirm)
            {
                ApplicationArea = All;
                Caption = 'Confirm Booking';
                Image = Approve;
                ToolTip = 'Confirm the facility booking.';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Confirmed;
                    Rec.Modify(true);
                end;
            }
            action(Complete)
            {
                ApplicationArea = All;
                Caption = 'Complete Booking';
                Image = Complete;
                ToolTip = 'Mark the booking as completed.';

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Completed;
                    Rec.Modify(true);
                end;
            }
        }
    }
}
