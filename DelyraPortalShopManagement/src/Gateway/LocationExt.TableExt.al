namespace Nubimancy.PortalShop.Gateway;

using Microsoft.Inventory.Location;

tableextension 61000 LocationPortalExt extends Location
{
    fields
    {
        field(61000; PTEPortalGatewayCode; Code[20])
        {
            Caption = 'Portal Gateway Code';
            ToolTip = 'Specifies the portal gateway installed at this location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Gateway";
        }
        field(61001; PTECulturalAdaptationProfile; Text[100])
        {
            Caption = 'Cultural Adaptation Profile';
            ToolTip = 'Specifies the cultural adaptation profile for this location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61002; PTEShopConfiguration; Text[100])
        {
            Caption = 'Shop Configuration';
            ToolTip = 'Specifies the shop configuration type for this location.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
