namespace Nubimancy.PortalShop.Customer;

using Microsoft.Sales.Document;

tableextension 61002 SalesHeaderPortalExt extends "Sales Header"
{
    fields
    {
        field(61000; PTEPortalFulfillmentMethod; Text[50])
        {
            Caption = 'Portal Fulfillment Method';
            ToolTip = 'Specifies the portal fulfillment method for this order (e.g., Portal Transfer, Workshop Direct, Standard).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61001; PTEOriginatingLocationCode; Code[10])
        {
            Caption = 'Originating Location Code';
            ToolTip = 'Specifies the shop location where this order was placed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(61002; PTEFulfillmentLocationCode; Code[10])
        {
            Caption = 'Fulfillment Location Code';
            ToolTip = 'Specifies the location where this order will be fulfilled or picked up.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
    }
}
