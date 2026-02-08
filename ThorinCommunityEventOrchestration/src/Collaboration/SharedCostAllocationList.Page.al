namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

page 64012 "Shared Cost Allocation List"
{
    Caption = 'Shared Cost Allocations';
    PageType = List;
    AboutTitle = 'About Shared Cost Allocations';
    AboutText = 'View cost allocations for shared convoys between Thorin and Bran. Track allocation methods, percentage splits, and amounts between ale and scroll transport operations.';
    SourceTable = "Shared Logistics Cost Allocation";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Convoy No."; Rec."Convoy No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the convoy.';
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the allocation type.';
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost.';
                }
                field("Allocation Method"; Rec."Allocation Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the allocation method.';
                }
                field("Thorin Allocation %"; Rec."Thorin Allocation %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Thorin allocation percentage.';
                }
                field("Thorin Allocation Amount"; Rec."Thorin Allocation Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Thorin allocation amount.';
                }
                field("Bran Allocation %"; Rec."Bran Allocation %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Bran allocation percentage.';
                }
                field("Bran Allocation Amount"; Rec."Bran Allocation Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Bran allocation amount.';
                }
                field("Posted to G/L"; Rec."Posted to G/L")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if posted.';
                }
            }
        }
    }
}
