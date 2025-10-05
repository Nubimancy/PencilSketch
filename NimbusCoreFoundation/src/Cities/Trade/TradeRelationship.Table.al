namespace Nimbus.CoreFoundation.Cities.Trade;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Trade relationships between cities
/// </summary>
table 80003 TradeRelationship
{
    Caption = 'Trade Relationship';
    DataClassification = CustomerContent;

    fields
    {
        field(1; FromCityCode; Code[20])
        {
            Caption = 'From City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
            NotBlank = true;
        }
        field(2; ToCityCode; Code[20])
        {
            Caption = 'To City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
            NotBlank = true;
        }
        field(10; RelationshipType; Option)
        {
            Caption = 'Relationship Type';
            DataClassification = CustomerContent;
            OptionMembers = Standard,Preferred,Restricted,Embargo;
            OptionCaption = 'Standard,Preferred,Restricted,Embargo';
        }
        field(11; TradeVolumeRating; Integer)
        {
            Caption = 'Trade Volume Rating';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(12; TariffPercentage; Decimal)
        {
            Caption = 'Tariff Percentage';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 0 : 2;
        }
        field(20; EstablishedDate; Date)
        {
            Caption = 'Established Date';
            DataClassification = CustomerContent;
        }
        field(21; ExpirationDate; Date)
        {
            Caption = 'Expiration Date';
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
        key(PK; FromCityCode, ToCityCode)
        {
            Clustered = true;
        }
        key(Reverse; ToCityCode, FromCityCode)
        {
        }
        key(Type; RelationshipType, TradeVolumeRating)
        {
        }
    }

    trigger OnInsert()
    begin
        ValidateRelationship();
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    local procedure ValidateRelationship()
    begin
        if FromCityCode = ToCityCode then
            Error(SameCityErr);
    end;

    var
        SameCityErr: Label 'From City and To City cannot be the same.';
}
