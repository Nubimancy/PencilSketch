namespace Nubimancy.EnchantRefresh.Process;

page 60011 "Refresh Order List"
{
    ApplicationArea = All;
    Caption = 'Refresh Orders';
    CardPageId = "Refresh Order Workspace";
    Editable = false;
    PageType = List;
    AboutTitle = 'Process enchantment refresh orders';
    AboutText = 'Manage enchantment refresh orders through their lifecycle, from initial degradation assessment to completion. Track refresh methods, process steps, and effectiveness restoration.';
    SourceTable = "Refresh Order";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }
                field("Enchantment Type Code"; Rec."Enchantment Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
                }
                field("Refresh Method"; Rec."Refresh Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh method.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status.';
                }
                field("Current Step Name"; Rec."Current Step Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current step.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field("Estimated Completion Date"; Rec."Estimated Completion Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated completion date.';
                }
                field("Rush Processing"; Rec."Rush Processing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether rush processing is applied.';
                }
                field("Total Price"; Rec."Total Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total price.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
