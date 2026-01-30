namespace Nubimancy.ArcaneScroll.ScrollOrder;

using Microsoft.Sales.Document;

tableextension 51003 "Sales Hdr Ext. - Arcane Scroll" extends "Sales Header"
{
    fields
    {
        field(51000; "Scroll Source Indicator"; Boolean)
        {
            Caption = 'Scroll Source Indicator';
            ToolTip = 'Specifies whether this sales order originated from a scroll order.';
            DataClassification = CustomerContent;
        }
        field(51001; "Scroll Auth. Status"; Enum "Scroll Auth. Status")
        {
            Caption = 'Scroll Authentication Status';
            ToolTip = 'Specifies the authentication status of the source scroll order.';
            DataClassification = CustomerContent;
        }
        field(51002; "Scroll Order Entry No."; Integer)
        {
            Caption = 'Scroll Order Entry No.';
            ToolTip = 'Specifies the scroll order entry number that created this sales order.';
            DataClassification = CustomerContent;
        }
        field(51003; "Source Realm"; Text[100])
        {
            Caption = 'Source Realm';
            ToolTip = 'Specifies the realm the scroll order originated from.';
            DataClassification = CustomerContent;
        }
    }
}
