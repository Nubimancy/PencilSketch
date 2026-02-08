namespace Nubimancy.PortalShop.Customer;

using Nubimancy.PortalShop.Gateway;

page 61006 "Portal Pickup Scheduling"
{
    Caption = 'Portal Pickup Scheduling';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Portal Pickup Schedule";
    AboutTitle = 'Schedule customer portal pickups';
    AboutText = 'Manage customer pickup schedules for items transferred through portal gateways. Track pickup status, scheduled times, and coordinate portal transfers for customer collection at designated locations.';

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
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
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
                field("Pickup Date"; Rec."Pickup Date")
                {
                    Caption = 'Pickup Date';
                    ApplicationArea = All;
                }
                field("Pickup Time"; Rec."Pickup Time")
                {
                    Caption = 'Pickup Time';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                    StyleExpr = PickupStatusStyle;
                }
                field("Transfer Order No."; Rec."Transfer Order No.")
                {
                    Caption = 'Transfer Order No.';
                    ApplicationArea = All;
                }
                field("Notes"; Rec."Notes")
                {
                    Caption = 'Notes';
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
