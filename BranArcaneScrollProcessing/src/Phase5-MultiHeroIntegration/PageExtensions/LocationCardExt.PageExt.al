namespace Nubimancy.ArcaneScroll.Integration;

using Microsoft.Inventory.Location;
using Nubimancy.ArcaneScroll.Climate;

pageextension 51001 "Location Card Ext. - Arcane" extends "Location Card"
{
    layout
    {
        addafter("Use As In-Transit")
        {
            group(ClimateSettings)
            {
                Caption = 'Climate Settings';

                field("Climate Zone Code"; Rec."Climate Zone Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate zone for this location. If blank, inherits from the city or realm.';
                }
            }
        }
    }
}
