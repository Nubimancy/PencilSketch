namespace Nimbus.CoreFoundation.Guilds.Registry;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Guild master data - represents professional guilds across realms
/// </summary>
table 80010 Guild
{
    Caption = 'Guild';
    DataClassification = CustomerContent;
    LookupPageId = GuildList;
    DrillDownPageId = GuildList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Guild Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Guild Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; GuildType; Enum GuildType)
        {
            Caption = 'Guild Type';
            DataClassification = CustomerContent;
        }
        field(10; HeadquartersCityCode; Code[20])
        {
            Caption = 'Headquarters City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(11; FoundedDate; Date)
        {
            Caption = 'Founded Date';
            DataClassification = CustomerContent;
        }
        field(12; GuildMasterName; Text[100])
        {
            Caption = 'Guild Master Name';
            DataClassification = CustomerContent;
        }
        field(13; GuildMasterContact; Text[100])
        {
            Caption = 'Guild Master Contact';
            DataClassification = CustomerContent;
        }
        field(20; MembershipFee; Decimal)
        {
            Caption = 'Membership Fee';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; RequiresCertification; Boolean)
        {
            Caption = 'Requires Certification';
            DataClassification = CustomerContent;
        }
        field(22; CertificationAuthority; Text[100])
        {
            Caption = 'Certification Authority';
            DataClassification = CustomerContent;
        }
        field(30; ActiveMemberCount; Integer)
        {
            Caption = 'Active Member Count';
            FieldClass = FlowField;
            CalcFormula = count(GuildMember where(GuildCode = field(Code), Status = const(Active)));
            Editable = false;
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
        key(Type; GuildType, Name)
        {
        }
        key(City; HeadquartersCityCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Name, GuildType)
        {
        }
        fieldgroup(Brick; Code, Name)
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

    trigger OnDelete()
    var
        GuildMember: Record GuildMember;
    begin
        GuildMember.SetRange(GuildCode, Code);
        if not GuildMember.IsEmpty() then
            Error(CannotDeleteGuildWithMembersErr, Code);
    end;

    var
        CannotDeleteGuildWithMembersErr: Label 'Cannot delete guild %1 because members are registered to it.', Comment = '%1 = Guild Code';
}
