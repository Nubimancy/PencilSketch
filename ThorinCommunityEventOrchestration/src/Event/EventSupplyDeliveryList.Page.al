namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;

page 64022 "Event Supply Delivery List"
{
    Caption = 'Event Supply Deliveries';
    PageType = ListPart;
    SourceTable = "Event Supply Delivery";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Delivery No."; Rec."Delivery No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery number.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item description.';
                }
                field("Quantity Contracted"; Rec."Quantity Contracted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies quantity contracted.';
                }
                field("Quantity Delivered"; Rec."Quantity Delivered")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies quantity delivered.';
                }
                field("Quantity Returned"; Rec."Quantity Returned")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies quantity returned.';
                }
                field("Delivery Status"; Rec."Delivery Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery status.';
                }
                field("Delivery Date"; Rec."Delivery Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery date.';
                }
                field("Quality Verified"; Rec."Quality Verified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if quality verified.';
                }
            }
        }
    }
}
