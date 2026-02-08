namespace Nubimancy.PortalShop.Customer;

using Microsoft.Sales.Customer;

tableextension 61001 CustomerPortalExt extends Customer
{
    fields
    {
        field(61000; PTEPreferredLocationCode; Code[10])
        {
            Caption = 'Preferred Location Code';
            ToolTip = 'Specifies the customer preferred shop location for pickups and orders.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(61001; Cross-LocationPurchases; Integer)
        {
            Caption = 'Cross-Location Purchases';
            ToolTip = 'Specifies the number of cross-location purchases made by this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(61002; PTELastPortalPickupDate; Date)
        {
            Caption = 'Last Portal Pickup Date';
            ToolTip = 'Specifies the date of the last portal pickup by this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
