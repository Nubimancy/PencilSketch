namespace Nimbus.Supply.FleetManagement;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Meetup Schedule - coordinated meetup points for caravan teams
/// </summary>
table 81011 MeetupSchedule
{
    Caption = 'Meetup Schedule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; MeetupNo; Code[20])
        {
            Caption = 'Meetup No.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; CityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(11; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(12; LocationName; Text[100])
        {
            Caption = 'Location Name';
            DataClassification = CustomerContent;
        }
        field(20; ScheduledDateTime; DateTime)
        {
            Caption = 'Scheduled Date Time';
            DataClassification = CustomerContent;
        }
        field(21; EstimatedDuration; Duration)
        {
            Caption = 'Estimated Duration';
            DataClassification = CustomerContent;
        }
        field(30; PrimaryTeamCode; Code[20])
        {
            Caption = 'Primary Team Code';
            DataClassification = CustomerContent;
            TableRelation = CaravanTeam;
        }
        field(31; TeamsExpectedCount; Integer)
        {
            Caption = 'Teams Expected Count';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(32; TeamsConfirmedCount; Integer)
        {
            Caption = 'Teams Confirmed Count';
            DataClassification = CustomerContent;
            MinValue = 0;
            Editable = false;
        }
        field(40; Purpose; Text[250])
        {
            Caption = 'Purpose';
            DataClassification = CustomerContent;
        }
        field(41; GoodsExchangePlanned; Boolean)
        {
            Caption = 'Goods Exchange Planned';
            DataClassification = CustomerContent;
        }
        field(42; IntelligenceSharing; Boolean)
        {
            Caption = 'Intelligence Sharing';
            DataClassification = CustomerContent;
        }
        field(50; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Planned,Confirmed,InProgress,Completed,Cancelled;
            OptionCaption = 'Planned,Confirmed,In Progress,Completed,Cancelled';
        }
        field(100; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; MeetupNo)
        {
            Clustered = true;
        }
        key(Schedule; ScheduledDateTime, CityCode)
        {
        }
        key(Status; Status, ScheduledDateTime)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;
}
