namespace Nubimancy.Supply.Integration;

pageextension 81061 "Sales Order Subform Supply Ext" extends "Sales Order Subform"
{
    layout
    {
        // Sales Order Subform extends Sales Line, not Sales Header.
        // Supply-relevant header fields (Fulfillment Location Code, Shipping Priority)
        // are surfaced on the Sales Order page header, not the subform.
    }
}
