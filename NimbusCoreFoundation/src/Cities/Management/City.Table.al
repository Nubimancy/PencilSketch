namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// City master data - represents cities across all magical realms
/// </summary>
table 80002 City
{
    Caption = 'City';
    DataClassification = CustomerContent;
    LookupPageId = CityList;
    DrillDownPageId = CityList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'City Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; RealmCode; Code[20])
        {
            Caption = 'Realm Code';
            DataClassification = CustomerContent;
            TableRelation = Realm;
        }
        field(10; Population; Integer)
        {
            Caption = 'Population';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; GeographicType; Enum GeographicType)
        {
            Caption = 'Geographic Type';
            DataClassification = CustomerContent;
        }
        field(12; CulturalAffinity; Enum CulturalAffinity)
        {
            Caption = 'Cultural Affinity';
            DataClassification = CustomerContent;
        }
        field(20; TradeHub; Boolean)
        {
            Caption = 'Trade Hub';
            DataClassification = CustomerContent;
        }
        field(21; PortalGatewayAvailable; Boolean)
        {
            Caption = 'Portal Gateway Available';
            DataClassification = CustomerContent;
        }
        field(22; CommerceRulesCode; Code[20])
        {
            Caption = 'Commerce Rules Code';
            DataClassification = CustomerContent;
            TableRelation = CommerceRules;
        }
        field(30; CoordinateX; Decimal)
        {
            Caption = 'X Coordinate';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(31; CoordinateY; Decimal)
        {
            Caption = 'Y Coordinate';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(32; CoordinateZ; Decimal)
        {
            Caption = 'Z Coordinate';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(40; MayorName; Text[100])
        {
            Caption = 'Mayor Name';
            DataClassification = CustomerContent;
        }
        field(41; MayorContact; Text[100])
        {
            Caption = 'Mayor Contact';
            DataClassification = CustomerContent;
        }
        field(50; EstablishedDate; Date)
        {
            Caption = 'Established Date';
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
        key(RealmName; RealmCode, Name)
        {
        }
        key(TradeHub; TradeHub, RealmCode)
        {
        }
        key(PortalGateway; PortalGatewayAvailable, RealmCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Name, RealmCode, Population)
        {
        }
        fieldgroup(Brick; Code, Name, GeographicType)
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
