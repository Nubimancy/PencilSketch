namespace Nimbus.CoreFoundation.Guilds.Coordination;

using Nimbus.CoreFoundation.Guilds.Registry;

/// <summary>
/// Staff Assignment - tracks guild members working for different businesses
/// </summary>
table 80012 StaffAssignment
{
    Caption = 'Staff Assignment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; AssignmentNo; Code[20])
        {
            Caption = 'Assignment No.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            DataClassification = CustomerContent;
            TableRelation = Guild;
        }
        field(11; MemberNo; Code[20])
        {
            Caption = 'Member No.';
            DataClassification = CustomerContent;
            TableRelation = GuildMember.MemberNo where(GuildCode = field(GuildCode));
        }
        field(20; BusinessName; Text[100])
        {
            Caption = 'Business Name';
            DataClassification = CustomerContent;
        }
        field(21; BusinessOwner; Text[100])
        {
            Caption = 'Business Owner';
            DataClassification = CustomerContent;
        }
        field(30; AssignmentType; Option)
        {
            Caption = 'Assignment Type';
            DataClassification = CustomerContent;
            OptionMembers = FullTime,PartTime,Contract,Temporary;
            OptionCaption = 'Full Time,Part Time,Contract,Temporary';
        }
        field(31; RoleDescription; Text[250])
        {
            Caption = 'Role Description';
            DataClassification = CustomerContent;
        }
        field(40; StartDate; Date)
        {
            Caption = 'Start Date';
            DataClassification = CustomerContent;
        }
        field(41; EndDate; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }
        field(42; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Completed,Suspended,Terminated;
            OptionCaption = 'Active,Completed,Suspended,Terminated';
        }
        field(50; CompensationRate; Decimal)
        {
            Caption = 'Compensation Rate';
            DataClassification = CustomerContent;
        }
        field(51; CompensationPeriod; Option)
        {
            Caption = 'Compensation Period';
            DataClassification = CustomerContent;
            OptionMembers = Hourly,Daily,Weekly,Monthly,Annual,PerJob;
            OptionCaption = 'Hourly,Daily,Weekly,Monthly,Annual,Per Job';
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
        key(PK; AssignmentNo)
        {
            Clustered = true;
        }
        key(Guild; GuildCode, MemberNo)
        {
        }
        key(Business; BusinessName, Status)
        {
        }
        key(Status; Status, StartDate)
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
