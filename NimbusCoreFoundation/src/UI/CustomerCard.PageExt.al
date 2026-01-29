namespace Nubimancy.CoreFoundation.UI;

using Nubimancy.CoreFoundation.Geographic;

pageextension 80000 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter(Payments)
        {
            group("City & Cultural Context")
            {
                Caption = 'City & Cultural Context';
                Visible = true;

                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Nubimancy city code for trade rules and cultural context.';

                    trigger OnValidate()
                    var
                        City: Record City;
                    begin
                        if (Rec."City Code" <> '') and City.Get(Rec."City Code") then
                            CityName := City.Name
                        else
                            CityName := '';
                    end;
                }
                field(CityName; CityName)
                {
                    ApplicationArea = All;
                    Caption = 'City Name';
                    Editable = false;
                    ToolTip = 'Specifies the name of the linked city.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        City: Record City;
    begin
        if (Rec."City Code" <> '') and City.Get(Rec."City Code") then
            CityName := City.Name
        else
            CityName := '';
    end;

    var
        CityName: Text[100];
}
