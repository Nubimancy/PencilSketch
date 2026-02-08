namespace Nubimancy.PortalShop.Transfer;

using Nubimancy.PortalShop.Gateway;

page 61005 "Portal Transfer List"
{
    Caption = 'Portal Transfer List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Portal Transfer Order";
    CardPageId = "Portal Transfer Management";
    Editable = false;
    AboutTitle = 'Manage portal transfers';
    AboutText = 'Track item transfers through portal gateways between shop locations. Monitor transfer status, scheduled dates, emergency transfers, and coordinate gateway capacity for inventory movement.';

    layout
    {
        area(Content)
        {
            repeater(Transfers)
            {
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                }
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    Caption = 'Origin Location Code';
                    ToolTip = 'Specifies the origin location.';
                    ApplicationArea = All;
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    Caption = 'Destination Location Code';
                    ToolTip = 'Specifies the destination location.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ApplicationArea = All;
                }
                field("Quantity"; Rec."Quantity")
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    Caption = 'Scheduled Date';
                    ToolTip = 'Specifies the scheduled date.';
                    ApplicationArea = All;
                }
                field("Transfer Cost"; Rec."Transfer Cost")
                {
                    Caption = 'Transfer Cost';
                    ToolTip = 'Specifies the cost for this transfer.';
                    ApplicationArea = All;
                }
                field("Is Emergency"; Rec."Is Emergency")
                {
                    Caption = 'Is Emergency';
                    ToolTip = 'Specifies whether this is an emergency transfer.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
