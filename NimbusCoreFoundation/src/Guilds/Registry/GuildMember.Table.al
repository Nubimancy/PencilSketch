namespace Nimbus.CoreFoundation.Guilds.Registry;

/// <summary>
/// Guild Member - represents individuals registered to guilds
/// </summary>
table 80011 GuildMember
{
    Caption = 'Guild Member';
    DataClassification = CustomerContent;

    fields
    {
        field(1; GuildCode; Code[20])
        {
            Caption = 'Guild Code';
            DataClassification = CustomerContent;
            TableRelation = Guild;
            NotBlank = true;
        }
        field(2; MemberNo; Code[20])
        {
            Caption = 'Member No.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; MemberName; Text[100])
        {
            Caption = 'Member Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(11; ContactEmail; Text[80])
        {
            Caption = 'Contact Email';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        field(12; ContactPhone; Text[30])
        {
            Caption = 'Contact Phone';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;
        }
        field(20; JoinDate; Date)
        {
            Caption = 'Join Date';
            DataClassification = CustomerContent;
        }
        field(21; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive,Suspended,Expelled;
            OptionCaption = 'Active,Inactive,Suspended,Expelled';
        }
        field(22; MembershipLevel; Option)
        {
            Caption = 'Membership Level';
            DataClassification = CustomerContent;
            OptionMembers = Apprentice,Journeyman,Master,GrandMaster;
            OptionCaption = 'Apprentice,Journeyman,Master,Grand Master';
        }
        field(30; CertificationNo; Code[20])
        {
            Caption = 'Certification No.';
            DataClassification = CustomerContent;
        }
        field(31; CertificationDate; Date)
        {
            Caption = 'Certification Date';
            DataClassification = CustomerContent;
        }
        field(32; CertificationExpiryDate; Date)
        {
            Caption = 'Certification Expiry Date';
            DataClassification = CustomerContent;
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
        key(PK; GuildCode, MemberNo)
        {
            Clustered = true;
        }
        key(Status; Status, GuildCode)
        {
        }
        key(Level; MembershipLevel, GuildCode)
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
