namespace Nubimancy.AleQuality.AleType;

tableextension 62031 ItemAleExt extends Item
{
    fields
    {
        field(62000; PTEAleTypeCode; Code[20])
        {
            Caption = 'Ale Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Ale Type Profile".Code;
            ToolTip = 'Specifies the ale type profile for preservation compatibility and quality tracking.';
        }
        field(62001; PTEPreservationCompatibility; Text[50])
        {
            Caption = 'Preservation Compatibility';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the preservation enchantment type compatible with this item.';
        }
        field(62002; OptimalDeliveryWindow(Days); Integer)
        {
            Caption = 'Optimal Delivery Window (Days)';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the optimal delivery window in days after sealing for peak quality.';
            MinValue = 0;
        }
        field(62003; PTEAleCategory; Enum "Ale Category")
        {
            Caption = 'Ale Category';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the ale classification category for this item.';
        }
    }
}
