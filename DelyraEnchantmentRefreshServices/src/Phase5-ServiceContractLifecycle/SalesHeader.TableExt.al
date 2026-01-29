namespace Nubimancy.EnchantRefresh.Contract;

tableextension 60003 "Sales Header Enchant Ext" extends "Sales Header"
{
    fields
    {
        field(60000; "Service Contract No."; Code[20])
        {
            Caption = 'Service Contract No.';
            DataClassification = CustomerContent;
            TableRelation = "Service Contract Header"."Contract No.";
            ToolTip = 'Specifies the service contract reference for warranty or refresh registration.';
        }
        field(60001; "Warranty Registration No."; Code[20])
        {
            Caption = 'Warranty Registration No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the warranty registration number for enchanted items in this order.';
        }
    }
}
