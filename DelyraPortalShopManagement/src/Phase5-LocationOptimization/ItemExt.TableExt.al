namespace Nubimancy.PortalShop.Optimization;

using Microsoft.Inventory.Item;

tableextension 61003 "Item Portal Ext" extends Item
{
    fields
    {
        field(61000; "Location Display Notes"; Text[250])
        {
            Caption = 'Location Display Notes';
            ToolTip = 'Specifies location-specific display and positioning notes for this item.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61001; "Demand Pattern Flag"; Text[50])
        {
            Caption = 'Demand Pattern Flag';
            ToolTip = 'Specifies demand pattern flags for cross-location analysis.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
