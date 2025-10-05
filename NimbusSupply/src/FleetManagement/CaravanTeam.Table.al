namespace Nimbus.Supply.FleetManagement;

using Nimbus.CoreFoundation.Guilds.Registry;

/// <summary>
/// Caravan Team - represents individual wagon teams in fleet
/// </summary>
table 81010 CaravanTeam
{
    Caption = 'Caravan Team';
    DataClassification = CustomerContent;
    LookupPageId = CaravanTeamList;
    DrillDownPageId = CaravanTeamList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Team Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Team Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; CaptainGuildCode; Code[20])
        {
            Caption = 'Captain Guild Code';
            DataClassification = CustomerContent;
            TableRelation = Guild;
        }
        field(11; CaptainMemberNo; Code[20])
        {
            Caption = 'Captain Member No.';
            DataClassification = CustomerContent;
            TableRelation = GuildMember.MemberNo where(GuildCode = field(CaptainGuildCode));
        }
        field(12; CaptainName; Text[100])
        {
            Caption = 'Captain Name';
            DataClassification = CustomerContent;
        }
        field(20; WagonCount; Integer)
        {
            Caption = 'Wagon Count';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; TotalCapacityWeight; Decimal)
        {
            Caption = 'Total Capacity Weight';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(22; TotalCapacityVolume; Decimal)
        {
            Caption = 'Total Capacity Volume';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(30; CurrentLocationCode; Code[10])
        {
            Caption = 'Current Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(31; CurrentRouteCode; Code[20])
        {
            Caption = 'Current Route Code';
            DataClassification = CustomerContent;
            TableRelation = Route;
        }
        field(32; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Available,InTransit,AtMeetup,Maintenance,Blocked;
            OptionCaption = 'Available,In Transit,At Meetup,Maintenance,Blocked';
        }
        field(40; SupportsClimateControl; Boolean)
        {
            Caption = 'Supports Climate Control';
            DataClassification = CustomerContent;
        }
        field(41; SupportsMagicalPreservation; Boolean)
        {
            Caption = 'Supports Magical Preservation';
            DataClassification = CustomerContent;
        }
        field(42; SupportsLiveCargo; Boolean)
        {
            Caption = 'Supports Live Cargo';
            DataClassification = CustomerContent;
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(Status; Status, CurrentLocationCode)
        {
        }
        key(Captain; CaptainGuildCode, CaptainMemberNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Name, CaptainName, Status)
        {
        }
        fieldgroup(Brick; Code, Name, Status)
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
