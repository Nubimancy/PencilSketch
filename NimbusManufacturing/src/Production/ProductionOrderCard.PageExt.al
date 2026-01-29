namespace Nubimancy.Manufacturing.Production;

pageextension 83010 "Production Order Card" extends "Released Production Order"
{
    layout
    {
        addafter(General)
        {
            group("Magical Manufacturing")
            {
                Caption = 'Magical Manufacturing';

                field("Custom Order No."; Rec."Custom Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the custom commission order number associated with this production order.';
                }
                field("Enchantment Level"; Rec."Enchantment Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical manufacturing level required for this production order (0-10).';
                }
                field("Magical Component Required"; Rec."Magical Component Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this production order requires magical components during manufacturing.';
                }
                field("Priority Rating"; Rec."Priority Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority level for this production order (1=Lowest, 5=Highest).';
                }
                field("Production Notes"; Rec."Production Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes and instructions for production operations.';
                    MultiLine = true;
                }
            }
        }
    }
}
