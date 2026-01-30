namespace Nubimancy.ArcaneScroll.Climate;

using Microsoft.Inventory.Item;

tableextension 51000 "Item Ext. - Arcane Scroll" extends Item
{
    fields
    {
        field(51000; "Preservation Requirement"; Enum "Preservation Type")
        {
            Caption = 'Preservation Requirement';
            ToolTip = 'Specifies the preservation type required for this item.';
            DataClassification = CustomerContent;
        }
        field(51001; "Climate Sensitivity"; Enum "Climate Sensitivity")
        {
            Caption = 'Climate Sensitivity';
            ToolTip = 'Specifies how sensitive this item is to climate conditions.';
            DataClassification = CustomerContent;
        }
    }
}
