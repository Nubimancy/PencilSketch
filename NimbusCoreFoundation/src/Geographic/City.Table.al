namespace Nubimancy.CoreFoundation.Geographic;

table 80001 City
{
    Caption = 'City';
    DataClassification = CustomerContent;
    DrillDownPageId = "City List";
    LookupPageId = "City List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the city.';
        }
        field(3; Country/RegionCode; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm (country/region) this city belongs to.';
        }
        field(10; Population; Integer)
        {
            Caption = 'Population';
            MinValue = 0;
            ToolTip = 'Specifies the approximate population of the city.';
        }
        field(11; EstablishedDate; Date)
        {
            Caption = 'Established Date';
            ToolTip = 'Specifies the date the city was founded or officially established.';
        }
        field(20; Latitude; Decimal)
        {
            Caption = 'Latitude';
            DecimalPlaces = 6;
            ToolTip = 'Specifies the geographic latitude coordinate of the city.';
        }
        field(21; Longitude; Decimal)
        {
            Caption = 'Longitude';
            DecimalPlaces = 6;
            ToolTip = 'Specifies the geographic longitude coordinate of the city.';
        }
        field(30; ClimateZone; Enum "Climate Zone")
        {
            Caption = 'Climate Zone';
            ToolTip = 'Specifies the local climate zone override for this city. If blank, the realm base climate zone is used.';
        }
        field(40; TradeHub; Boolean)
        {
            Caption = 'Trade Hub';
            ToolTip = 'Specifies whether this city is a major trade hub with enhanced commerce facilities.';
        }
        field(41; PortalGateway; Boolean)
        {
            Caption = 'Portal Gateway';
            ToolTip = 'Specifies whether this city has portal gateway infrastructure for magical transport.';
        }
        field(50; ImportSpecialization; Text[250])
        {
            Caption = 'Import Specialization';
            ToolTip = 'Specifies the types of goods this city specializes in importing.';
        }
        field(51; ExportSpecialization; Text[250])
        {
            Caption = 'Export Specialization';
            ToolTip = 'Specifies the types of goods this city specializes in exporting.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(RealmKey; "Country/Region Code")
        {
        }
        key(NameKey; Name)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, "Country/Region Code")
        {
        }
        fieldgroup(Brick; "Code", Name, "Climate Zone", "Trade Hub")
        {
        }
    }

    /// Returns the effective climate zone for this city.
    /// If the city has a local override, that is returned.
    /// Otherwise, the realm's base climate zone is inherited.
    procedure GetEffectiveClimateZone(): Enum "Climate Zone"
    var
        CountryRegion: Record "Country/Region";
        IntEvents: Codeunit IntegrationEvents;
        ClimateZone: Enum "Climate Zone";
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeGetEffectiveClimateZone(Rec, ClimateZone, IsHandled);
        if IsHandled then
            exit(ClimateZone);

        if "Climate Zone" <> "Climate Zone"::" " then
            ClimateZone := "Climate Zone"
        else if CountryRegion.Get("Country/Region Code") then begin
            CountryRegion.SetLoadFields("Climate Zone");
            ClimateZone := CountryRegion."Climate Zone";
        end else
            ClimateZone := "Climate Zone"::" ";

        IntEvents.OnAfterGetEffectiveClimateZone(Rec, ClimateZone);
        exit(ClimateZone);
    end;
}
