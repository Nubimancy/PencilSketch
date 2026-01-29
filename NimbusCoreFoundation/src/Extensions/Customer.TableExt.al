namespace Nubimancy.CoreFoundation.Extensions;

using Nubimancy.CoreFoundation.Geographic;

tableextension 80002 "Customer Ext" extends Customer
{
    fields
    {
        field(80000; "City Code"; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
            ToolTip = 'Specifies the Nubimancy city code for trade rules, cultural context, and geographic data.';

            trigger OnValidate()
            var
                City: Record City;
            begin
                if "City Code" <> '' then begin
                    City.Get("City Code");
                    City := City;
                end;
            end;
        }
    }
}
