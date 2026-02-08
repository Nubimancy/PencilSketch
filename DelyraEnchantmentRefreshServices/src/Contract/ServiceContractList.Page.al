namespace Nubimancy.EnchantRefresh.Contract;

using Nubimancy.EnchantRefresh.CoreModel;

page 60041 "Service Contract Enchant List"
{
    ApplicationArea = All;
    Caption = 'Enchantment Service Contracts';
    CardPageId = "Service Contract Management";
    Editable = false;
    PageType = List;
    AboutTitle = 'Manage enchantment refresh contracts';
    AboutText = 'Track service contracts for enchantment refresh services, including refresh frequency, material inclusion, and scheduled maintenance cycles for enchanted items.';
    SourceTable = "Service Contract Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Contract No."; Rec."Contract No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the BC contract status.';
                }
                field("Enchant Contract Status"; Rec."Enchant Contract Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment contract status.';
                }
                field("Refresh Frequency (Days)"; Rec."Refresh Frequency (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh frequency.';
                }
                field("Enchant Priority Level"; Rec."Enchant Priority Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority level.';
                }
                field("Material Inclusion"; Rec."Material Inclusion")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies material inclusion.';
                }
                field("Last Refresh Date"; Rec."Last Refresh Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last refresh date.';
                }
                field("Next Scheduled Refresh"; Rec."Next Scheduled Refresh")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next scheduled refresh.';
                }
                field("Total Refreshes Completed"; Rec."Total Refreshes Completed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total refreshes completed.';
                }
                field("Annual Amount"; Rec."Annual Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the annual amount.';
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
