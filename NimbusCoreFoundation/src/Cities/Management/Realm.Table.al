namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Realm master data - represents magical realms/dimensions
/// </summary>
table 80001 Realm
{
    Caption = 'Realm';
    DataClassification = CustomerContent;
    LookupPageId = RealmList;
    DrillDownPageId = RealmList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Realm Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Realm Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(10; MagicalIntensity; Integer)
        {
            Caption = 'Magical Intensity';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(11; StabilityRating; Integer)
        {
            Caption = 'Stability Rating';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(12; AccessRestricted; Boolean)
        {
            Caption = 'Access Restricted';
            DataClassification = CustomerContent;
        }
        field(20; GovernanceType; Text[50])
        {
            Caption = 'Governance Type';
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
        key(Name; Name)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Name, MagicalIntensity)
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
        City: Record City;
    begin
        City.SetRange(RealmCode, Code);
        if not City.IsEmpty() then
            Error(CannotDeleteRealmWithCitiesErr, Code);
    end;

    var
        CannotDeleteRealmWithCitiesErr: Label 'Cannot delete realm %1 because cities are assigned to it.', Comment = '%1 = Realm Code';
}
