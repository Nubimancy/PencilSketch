namespace Nubimancy.CoreFoundation.Extensions;

using Nubimancy.CoreFoundation.Geographic;

tableextension 80004 LocationExt extends Location
{
    fields
    {
        field(80000; NIMCityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
            ToolTip = 'Specifies the Nubimancy city code for route planning and geographic data.';

            trigger OnValidate()
            var
                City: Record City;
                IntEvents: Codeunit IntegrationEvents;
                RecRef: RecordRef;
                IsHandled: Boolean;
            begin
                RecRef.GetTable(Rec);
                IntEvents.OnBeforeCityCodeValidate(RecRef, NIMCityCode, IsHandled);
                if IsHandled then
                    exit;

                if NIMCityCode <> '' then begin
                    City.Get(NIMCityCode);
                    City := City;
                end;

                IntEvents.OnAfterCityCodeValidate(RecRef, NIMCityCode);
            end;
        }
        field(80001; NIMClimateZone; Enum "Climate Zone")
        {
            Caption = 'Climate Zone';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the facility-level climate zone override. If blank, the city or realm climate zone is inherited.';
        }
    }

    /// Returns the effective climate zone for this location.
    /// Inheritance chain: Location → City → Realm (first non-blank wins).
    procedure GetEffectiveClimateZone(): Enum "Climate Zone"
    var
        City: Record City;
    begin
        if "Climate Zone" <> "Climate Zone"::" " then
            exit("Climate Zone");

        if ("City Code" <> '') and City.Get("City Code") then begin
            City.SetLoadFields("Climate Zone", "Country/Region Code");
            exit(City.GetEffectiveClimateZone());
        end;

        exit("Climate Zone"::" ");
    end;
}
