namespace Nubimancy.ArcaneScroll.ScrollOrder;

page 51007 "Scroll Order Card"
{
    Caption = 'Scroll Order Card';
    PageType = Card;
    AboutTitle = 'About Scroll Order';
    AboutText = 'Process arcane scroll orders received via magical transmission. Authenticate sender signatures, verify item availability, link to sales orders, and manage scroll content and responses.';
    ApplicationArea = All;
    SourceTable = "Scroll Order";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                    Editable = false;
                }
                field("Scroll Received Date"; Rec."Scroll Received Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the scroll was received.';
                }
                field("Scroll Received Time"; Rec."Scroll Received Time")
                {
                    ApplicationArea = All;
                }
                field("Sender Code"; Rec."Sender Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sender code.';
                }
                field("Source Realm"; Rec."Source Realm")
                {
                    ApplicationArea = All;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority.';
                }
            }
            group(Authentication)
            {
                Caption = 'Authentication';

                field("Sender Signature"; Rec."Sender Signature")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sender signature.';
                }
                field("Auth. Status"; Rec."Auth. Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication status.';
                }
                field("Order Status"; Rec."Order Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order status.';
                }
            }
            group(OrderDetails)
            {
                Caption = 'Order Details';

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the requested item.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item description.';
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
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked sales order.';
                }
            }
            group(ScrollContent)
            {
                Caption = 'Scroll Content';

                field("Scroll Content"; Rec."Scroll Content")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the raw scroll content.';
                    MultiLine = true;
                }
            }
            group(Response)
            {
                Caption = 'Response';

                field("Response Sent"; Rec."Response Sent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a response was sent.';
                }
                field("Response Content"; Rec."Response Content")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the response content.';
                    MultiLine = true;
                }
            }
            group(Processing)
            {
                Caption = 'Processing';

                field("Processed By"; Rec."Processed By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who processed this order.';
                }
                field("Processed Date"; Rec."Processed Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this order was processed.';
                }
            }
        }
    }
}
