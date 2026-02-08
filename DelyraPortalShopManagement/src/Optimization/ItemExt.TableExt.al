namespace Nubimancy.PortalShop.Optimization;

using Microsoft.Inventory.Item;

tableextension 61003 ItemPortalExt extends Item
{
    fields
    {
        field(61000; PTELocationDisplayNotes; Text[250])
        {
            Caption = 'Location Display Notes';
            ToolTip = 'Specifies location-specific display and positioning notes for this item.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61001; PTEDemandPatternFlag; Text[50])
        {
            Caption = 'Demand Pattern Flag';
            ToolTip = 'Specifies demand pattern flags for cross-location analysis.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
