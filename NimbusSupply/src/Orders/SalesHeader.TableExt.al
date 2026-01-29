namespace Nubimancy.Supply.Orders;

/// <summary>
/// Extends Sales Header with fulfillment location and shipping priority.
/// </summary>
tableextension 81021 "Sales Header" extends "Sales Header"
{
    fields
    {
        field(81010; "Fulfillment Location Code"; Code[10])
        {
            Caption = 'Fulfillment Location Code';
            ToolTip = 'Specifies the location code from which the sales order will be fulfilled.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(81011; "Shipping Priority"; Option)
        {
            Caption = 'Shipping Priority';
            ToolTip = 'Specifies the shipping priority level for this sales order.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Standard,Express,Urgent,Emergency;
            OptionCaption = ' ,Standard,Express,Urgent,Emergency';
        }
    }
}
