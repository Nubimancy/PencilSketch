namespace Nubimancy.PortalShop.Customer;

using Nubimancy.PortalShop.Gateway;

page 61006 "Portal Pickup Scheduling"
{
    Caption = 'Portal Pickup Scheduling';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Portal Pickup Schedule";

    layout
    {
        area(Content)
        {
            repeater(Pickups)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ToolTip = 'Specifies the entry number.';
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Caption = 'Customer No.';
                    ToolTip = 'Specifies the customer for this pickup appointment.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location for pickup.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item for pickup.';
                    ApplicationArea = All;
                }
                field("Quantity"; Rec."Quantity")
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity for pickup.';
                    ApplicationArea = All;
                }
                field("Pickup Date"; Rec."Pickup Date")
                {
                    Caption = 'Pickup Date';
                    ToolTip = 'Specifies the scheduled pickup date.';
                    ApplicationArea = All;
                }
                field("Pickup Time"; Rec."Pickup Time")
                {
                    Caption = 'Pickup Time';
                    ToolTip = 'Specifies the scheduled pickup time.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current status of the pickup.';
                    ApplicationArea = All;
                    StyleExpr = PickupStatusStyle;
                }
                field("Transfer Order No."; Rec."Transfer Order No.")
                {
                    Caption = 'Transfer Order No.';
                    ToolTip = 'Specifies the portal transfer order for this pickup.';
                    ApplicationArea = All;
                }
                field("Notes"; Rec."Notes")
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies any notes for this pickup appointment.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkReady)
            {
                Caption = 'Mark Ready';
                ToolTip = 'Marks the selected pickup as ready for collection.';
                ApplicationArea = All;
                Image = Approve;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Enum::"Pickup Status"::Ready);
                    Rec.Modify(true);
                end;
            }
            action(MarkCollected)
            {
                Caption = 'Mark Collected';
                ToolTip = 'Marks the selected pickup as collected by the customer.';
                ApplicationArea = All;
                Image = Completed;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Enum::"Pickup Status"::Collected);
                    Rec."Collected Date" := Today();
                    Rec.Modify(true);
                end;
            }
            action(MarkExpired)
            {
                Caption = 'Mark Expired';
                ToolTip = 'Marks the selected pickup as expired.';
                ApplicationArea = All;
                Image = Cancel;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Enum::"Pickup Status"::Expired);
                    Rec.Modify(true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(MarkReady_Promoted; MarkReady)
                {
                }
                actionref(MarkCollected_Promoted; MarkCollected)
                {
                }
                actionref(MarkExpired_Promoted; MarkExpired)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Scheduled:
                PickupStatusStyle := 'Ambiguous';
            Rec.Status::Ready:
                PickupStatusStyle := 'Favorable';
            Rec.Status::Collected:
                PickupStatusStyle := 'Standard';
            Rec.Status::Expired:
                PickupStatusStyle := 'Unfavorable';
            else
                PickupStatusStyle := 'Standard';
        end;
    end;

    var
        PickupStatusStyle: Text;
}
