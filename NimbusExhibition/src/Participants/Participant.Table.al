namespace Nimbus.Exhibition.Participants;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Participant - fighters, students, visitors, researchers
/// </summary>
table 82001 Participant
{
    Caption = 'Participant';
    DataClassification = CustomerContent;
    LookupPageId = ParticipantList;
    DrillDownPageId = ParticipantList;

    fields
    {
        field(1; No; Code[20])
        {
            Caption = 'Participant No.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; ParticipantType; Enum ParticipantType)
        {
            Caption = 'Participant Type';
            DataClassification = CustomerContent;
        }
        field(10; HomeCityCode; Code[20])
        {
            Caption = 'Home City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(11; CurrentCityCode; Code[20])
        {
            Caption = 'Current City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(20; ContactEmail; Text[80])
        {
            Caption = 'Contact Email';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        field(21; ContactPhone; Text[30])
        {
            Caption = 'Contact Phone';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;
        }
        field(30; SkillLevel; Integer)
        {
            Caption = 'Skill Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(31; ExperienceYears; Integer)
        {
            Caption = 'Experience Years';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(40; DateOfBirth; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = CustomerContent;
        }
        field(41; Age; Integer)
        {
            Caption = 'Age';
            FieldClass = FlowField;
            CalcFormula = count(Participant);
            Editable = false;
        }
        field(50; RegistrationDate; Date)
        {
            Caption = 'Registration Date';
            DataClassification = CustomerContent;
        }
        field(51; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive,Suspended,Retired;
            OptionCaption = 'Active,Inactive,Suspended,Retired';
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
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
        key(PK; No)
        {
            Clustered = true;
        }
        key(Type; ParticipantType, Name)
        {
        }
        key(City; HomeCityCode, ParticipantType)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; No, Name, ParticipantType, HomeCityCode)
        {
        }
        fieldgroup(Brick; No, Name, ParticipantType)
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
