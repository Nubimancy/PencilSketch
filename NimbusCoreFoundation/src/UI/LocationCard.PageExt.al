namespace Nubimancy.CoreFoundation.UI;

using Nubimancy.CoreFoundation.Geographic;

pageextension 80002 "Location Card Ext" extends "Location Card"
{
    layout
    {
        addafter(Warehouse)
        {
            group("Climate & Geography")
            {
                Caption = 'Climate & Geography';
                Visible = true;

                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Nubimancy city code for route planning and geographic data.';

                    trigger OnValidate()
                    var
                        City: Record City;
                    begin
                        if (Rec."City Code" <> '') and City.Get(Rec."City Code") then begin
                            CityName := City.Name;
                            EffectiveClimateZone := Format(Rec.GetEffectiveClimateZone());
                        end else begin
                            CityName := '';
                            EffectiveClimateZone := '';
                        end;
                    end;
                }
                field(CityName; CityName)
                {
                    ApplicationArea = All;
                    Caption = 'City Name';
                    Editable = false;
                    ToolTip = 'Specifies the name of the linked city.';
                }
                field("Climate Zone"; Rec."Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the facility-level climate zone override.';
                }
                field(EffectiveClimateZone; EffectiveClimateZone)
                {
                    ApplicationArea = All;
                    Caption = 'Effective Climate Zone';
                    Editable = false;
                    ToolTip = 'Specifies the effective climate zone after inheritance (Location -> City -> Realm).';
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
        EffectiveClimateZone := Format(Rec.GetEffectiveClimateZone());
    end;

    var
        CityName: Text[100];
        EffectiveClimateZone: Text[50];
}
