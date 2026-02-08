namespace Nubimancy.ArcaneScroll.ScrollOrder;

page 51006 "Scroll Order Processing"
{
    Caption = 'Scroll Order Processing';
    PageType = List;
    AboutTitle = 'About Scroll Order Processing';
    AboutText = 'Process incoming scroll orders with authentication status verification. Manually authenticate, process orders into sales orders, or reject unauthenticated scroll transmissions.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Scroll Order";
    CardPageId = "Scroll Order Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Scroll Received Date"; Rec."Scroll Received Date")
                {
                    ApplicationArea = All;
                }
                field("Sender Code"; Rec."Sender Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scroll sender.';
                }
                field("Auth. Status"; Rec."Auth. Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication status.';
                    StyleExpr = AuthStatusStyle;
                }
                field("Order Status"; Rec."Order Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order status.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item requested.';
                }
                field("Requested Quantity"; Rec."Requested Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the requested quantity.';
                }
                field("Available Quantity"; Rec."Available Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the available quantity.';
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority.';
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked sales order.';
                }
                field("Response Sent"; Rec."Response Sent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a response was sent.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ProcessOrder)
            {
                Caption = 'Process Order';
                ToolTip = 'Process the authenticated scroll order into a sales order.';
                ApplicationArea = All;
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ScrollParser: Codeunit "Scroll Parser";
                begin
                    ScrollParser.ProcessAuthenticatedOrder(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(ManuallyAuthenticate)
            {
                Caption = 'Manually Authenticate';
                ToolTip = 'Manually authenticate an unauthenticated scroll order.';
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ScrollAuth: Codeunit "Scroll Authenticator";
                begin
                    ScrollAuth.ManuallyAuthenticate(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(RejectScroll)
            {
                Caption = 'Reject';
                ToolTip = 'Reject this scroll order.';
                ApplicationArea = All;
                Image = Reject;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ScrollAuth: Codeunit "Scroll Authenticator";
                begin
                    ScrollAuth.RejectScroll(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    var
        AuthStatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec."Auth. Status" of
            Rec."Auth. Status"::Authenticated:
                AuthStatusStyle := 'Favorable';
            Rec."Auth. Status"::Unauthenticated:
                AuthStatusStyle := 'Unfavorable';
            Rec."Auth. Status"::"Pending Manual Review":
                AuthStatusStyle := 'Ambiguous';
            Rec."Auth. Status"::Rejected:
                AuthStatusStyle := 'Unfavorable';
            else
                AuthStatusStyle := 'Standard';
        end;
    end;
}
