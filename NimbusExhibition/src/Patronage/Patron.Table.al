namespace Nimbus.Exhibition.Patronage;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Patron - funding sources for conservation and programs
/// </summary>
table 82030 Patron
{
    Caption = 'Patron';
    DataClassification = CustomerContent;
    LookupPageId = PatronList;
    DrillDownPageId = PatronList;

    fields
    {
        field(1; No; Code[20])
        {
            Caption = 'Patron No.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Patron Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; PatronType; Option)
        {
            Caption = 'Patron Type';
            DataClassification = CustomerContent;
            OptionMembers = Individual,Organization,Noble,Merchant,Academic;
            OptionCaption = 'Individual,Organization,Noble,Merchant,Academic';
        }
        field(11; PatronTier; Enum PatronTier)
        {
            Caption = 'Patron Tier';
            DataClassification = CustomerContent;
        }
        field(20; CityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(21; ContactPerson; Text[100])
        {
            Caption = 'Contact Person';
            DataClassification = CustomerContent;
        }
        field(22; ContactEmail; Text[80])
        {
            Caption = 'Contact Email';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        field(23; ContactPhone; Text[30])
        {
            Caption = 'Contact Phone';
            DataClassification = CustomerContent;
            ExtendedDatatype = PhoneNo;
        }
        field(30; PatronageSinceDate; Date)
        {
            Caption = 'Patronage Since Date';
            DataClassification = CustomerContent;
        }
        field(31; TotalContributions; Decimal)
        {
            Caption = 'Total Contributions';
            FieldClass = FlowField;
            CalcFormula = sum(PatronageContribution.Amount where(PatronNo = field(No)));
            Editable = false;
        }
        field(40; ConservationInterests; Text[250])
        {
            Caption = 'Conservation Interests';
            DataClassification = CustomerContent;
        }
        field(41; EthicalRequirements; Text[250])
        {
            Caption = 'Ethical Requirements';
            DataClassification = CustomerContent;
        }
        field(50; RecognitionLevel; Option)
        {
            Caption = 'Recognition Level';
            DataClassification = CustomerContent;
            OptionMembers = Anonymous,Public,Featured;
            OptionCaption = 'Anonymous,Public,Featured';
        }
        field(51; AllowPublicRecognition; Boolean)
        {
            Caption = 'Allow Public Recognition';
            DataClassification = CustomerContent;
        }
        field(60; Status; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive,Suspended;
            OptionCaption = 'Active,Inactive,Suspended';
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
        key(Type; PatronType, PatronTier)
        {
        }
        key(City; CityCode, Name)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; No, Name, PatronTier, CityCode)
        {
        }
        fieldgroup(Brick; No, Name, PatronTier)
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
