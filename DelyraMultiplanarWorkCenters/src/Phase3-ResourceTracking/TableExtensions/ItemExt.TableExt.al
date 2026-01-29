namespace Nubimancy.MultiPlanar.Resources;

using Microsoft.Inventory.Item;
using Nubimancy.MultiPlanar.Foundation;

tableextension 59002 "Item Ext." extends Item
{
    fields
    {
        field(59000; "Dimensional Stability Rating"; Enum "Stability Rating")
        {
            Caption = 'Dimensional Stability Rating';
            ToolTip = 'Specifies how this item behaves in pocket dimension accelerated time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59001; "Cross-Reality Testing Req."; Boolean)
        {
            Caption = 'Cross-Reality Testing Required';
            ToolTip = 'Specifies whether this item requires cross-reality testing before certification.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59002; "Dimensional Aging Rate"; Decimal)
        {
            Caption = 'Dimensional Aging Rate';
            ToolTip = 'Specifies the aging rate factor in pocket dimension (1.0 = normal, <1.0 = slower, >1.0 = faster).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
            InitValue = 1;
        }
    }
}
