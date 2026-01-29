namespace Nubimancy.Supply.Integration;

using Nubimancy.Supply.Route;
using Nubimancy.Supply.Setup;

pageextension 81062 "Transfer Order Supply Ext" extends "Transfer Order"
{
    layout
    {
        addlast(General)
        {
            group("Supply Route")
            {
                Caption = 'Supply Route';

                field("Route Code"; Rec."Route Code")
                {
                    ApplicationArea = All;
                    Caption = 'Route Code';
                    ToolTip = 'Specifies the route code for this transfer order, defining the path between locations.';
                }
                field("Estimated Delivery Date"; Rec."Estimated Delivery Date")
                {
                    ApplicationArea = All;
                    Caption = 'Estimated Delivery Date';
                    ToolTip = 'Specifies the estimated delivery date based on route transit time and difficulty.';
                }
            }
        }
    }
}
