namespace Nubimancy.PortalShop.Customer;

using Microsoft.Sales.Customer;

tableextension 61001 "Customer Portal Ext" extends Customer
{
    fields
    {
        field(61000; "Preferred Location Code"; Code[10])
        {
            Caption = 'Preferred Location Code';
            ToolTip = 'Specifies the customer preferred shop location for pickups and orders.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(61001; "Cross-Location Purchases"; Integer)
        {
            Caption = 'Cross-Location Purchases';
            ToolTip = 'Specifies the number of cross-location purchases made by this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(61002; "Last Portal Pickup Date"; Date)
        {
            Caption = 'Last Portal Pickup Date';
            ToolTip = 'Specifies the date of the last portal pickup by this customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
