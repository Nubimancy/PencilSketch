namespace Nubimancy.EnchantRefresh.Process;

page 60011 RefreshOrderList
{
    ApplicationArea = All;
    Caption = 'Refresh Orders';
    CardPageId = RefreshOrderWorkspace;
    Editable = false;
    PageType = List;
    AboutTitle = 'Process enchantment refresh orders';
    AboutText = 'Manage enchantment refresh orders through their lifecycle, from initial degradation assessment to completion. Track refresh methods, process steps, and effectiveness restoration.';
    SourceTable = RefreshOrder;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec.No)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer.';
                }
                field("Customer Name"; Rec.CustomerName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }
                field("Enchantment Type Code"; Rec.EnchantmentTypeCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
                }
                field("Refresh Method"; Rec.RefreshMethod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh method.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status.';
                }
                field("Current Step Name"; Rec.CurrentStepName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current step.';
                }
                field("Order Date"; Rec.OrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field("Estimated Completion Date"; Rec.EstimatedCompletionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated completion date.';
                }
                field("Rush Processing"; Rec.RushProcessing)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether rush processing is applied.';
                }
                field("Total Price"; Rec.TotalPrice)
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
