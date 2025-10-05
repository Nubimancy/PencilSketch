namespace Nimbus.Supply.RoutePlanning;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Route - shipping routes between cities
/// </summary>
table 81002 Route
{
    Caption = 'Route';
    DataClassification = CustomerContent;
    LookupPageId = RouteList;
    DrillDownPageId = RouteList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Route Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(10; FromCityCode; Code[20])
        {
            Caption = 'From City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
            NotBlank = true;
        }
        field(11; ToCityCode; Code[20])
        {
            Caption = 'To City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
            NotBlank = true;
        }
        field(20; PrimaryTransportMethod; Enum TransportMethod)
        {
            Caption = 'Primary Transport Method';
            DataClassification = CustomerContent;
        }
        field(21; MultiModal; Boolean)
        {
            Caption = 'Multi-Modal';
            DataClassification = CustomerContent;
        }
        field(30; TotalDistance; Decimal)
        {
            Caption = 'Total Distance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(31; DistanceUnit; Option)
        {
            Caption = 'Distance Unit';
            DataClassification = CustomerContent;
            OptionMembers = Miles,Kilometers,Leagues;
            OptionCaption = 'Miles,Kilometers,Leagues';
        }
        field(40; EstimatedTransitTime; Duration)
        {
            Caption = 'Estimated Transit Time';
            DataClassification = CustomerContent;
        }
        field(41; MinimumTransitTime; Duration)
        {
            Caption = 'Minimum Transit Time';
            DataClassification = CustomerContent;
        }
        field(42; MaximumTransitTime; Duration)
        {
            Caption = 'Maximum Transit Time';
            DataClassification = CustomerContent;
        }
        field(50; DifficultyRating; Integer)
        {
            Caption = 'Difficulty Rating';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(51; GeographicChallenges; Text[250])
        {
            Caption = 'Geographic Challenges';
            DataClassification = CustomerContent;
        }
        field(60; BaseCostAmount; Decimal)
        {
            Caption = 'Base Cost Amount';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(61; CostPerUnitWeight; Decimal)
        {
            Caption = 'Cost Per Unit Weight';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(62; CostPerUnitVolume; Decimal)
        {
            Caption = 'Cost Per Unit Volume';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(70; PreservationSuitability; Integer)
        {
            Caption = 'Preservation Suitability';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(71; SupportsPortalGateway; Boolean)
        {
            Caption = 'Supports Portal Gateway';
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
        key(Cities; FromCityCode, ToCityCode)
        {
        }
        key(Transport; PrimaryTransportMethod, TotalDistance)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, FromCityCode, ToCityCode)
        {
        }
        fieldgroup(Brick; Code, FromCityCode, ToCityCode)
        {
        }
    }

    trigger OnInsert()
    begin
        ValidateRoute();
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    local procedure ValidateRoute()
    begin
        if FromCityCode = ToCityCode then
            Error(SameCityErr);
    end;

    var
        SameCityErr: Label 'From City and To City cannot be the same.';
}
