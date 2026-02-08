namespace Nubimancy.CoreFoundation.Extensions;

using Nubimancy.CoreFoundation.Geographic;

tableextension 80002 CustomerExt extends Customer
{
    fields
    {
        field(80000; NIMCityCode; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
            ToolTip = 'Specifies the Nubimancy city code for trade rules, cultural context, and geographic data.';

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
    }
}
