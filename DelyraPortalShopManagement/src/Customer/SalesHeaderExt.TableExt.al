namespace Nubimancy.PortalShop.Customer;

using Microsoft.Sales.Document;

tableextension 61002 "Sales Header Portal Ext" extends "Sales Header"
{
    fields
    {
        field(61000; "Portal Fulfillment Method"; Text[50])
        {
            Caption = 'Portal Fulfillment Method';
            ToolTip = 'Specifies the portal fulfillment method for this order (e.g., Portal Transfer, Workshop Direct, Standard).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(61001; "Originating Location Code"; Code[10])
        {
            Caption = 'Originating Location Code';
            ToolTip = 'Specifies the shop location where this order was placed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(61002; "Fulfillment Location Code"; Code[10])
        {
            Caption = 'Fulfillment Location Code';
            ToolTip = 'Specifies the location where this order will be fulfilled or picked up.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
    }
}
