namespace Nimbus.Supply.FleetManagement;

/// <summary>
/// List page for Meetup Schedules
/// </summary>
page 81022 MeetupScheduleList
{
    Caption = 'Meetup Schedules';
    PageType = List;
    SourceTable = MeetupSchedule;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(MeetupNo; Rec.MeetupNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the meetup number.';
                }
                field(CityCode; Rec.CityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where meetup occurs.';
                }
                field(LocationName; Rec.LocationName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location name.';
                }
                field(ScheduledDateTime; Rec.ScheduledDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled date and time.';
                }
                field(EstimatedDuration; Rec.EstimatedDuration)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated duration.';
                }
                field(TeamsExpectedCount; Rec.TeamsExpectedCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected number of teams.';
                }
                field(TeamsConfirmedCount; Rec.TeamsConfirmedCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the confirmed number of teams.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the meetup status.';
                }
            }
        }
    }
}
