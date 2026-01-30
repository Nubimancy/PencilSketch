namespace Nubimancy.ArcaneScroll.Integration;

using Microsoft.Inventory.Item;
using Nubimancy.ArcaneScroll.Climate;

pageextension 51000 "Item Card Ext. - Arcane Scroll" extends "Item Card"
{
    layout
    {
        addafter("Item Tracking Code")
        {
            group(PreservationRequirements)
            {
                Caption = 'Preservation Requirements';

                field("Preservation Requirement"; Rec."Preservation Requirement")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation type required for this item.';
                }
                field("Climate Sensitivity"; Rec."Climate Sensitivity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how sensitive this item is to climate conditions.';
                }
            }
        }
    }
}
