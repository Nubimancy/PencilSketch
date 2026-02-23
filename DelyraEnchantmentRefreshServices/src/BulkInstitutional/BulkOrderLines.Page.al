namespace Nubimancy.EnchantRefresh.BulkInstitutional;

page 60059 BulkOrderLines
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Bulk Order Lines';
    PageType = ListPart;
    SourceTable = BulkOrderLine;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Line No."; Rec.LineNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number.';
                }
                field("Enchantment Type"; Rec.EnchantmentTypeCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type on this line.';
                }
                field("Enchantment Type Description"; Rec.EnchantmentTypeDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type description.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity ordered.';
                }
                field("Unit Price"; Rec.UnitPrice)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit price before discount.';
                }
                field("Line Discount %"; Rec.LineDiscountPercent)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the volume discount percentage for this line.';
                }
                field("Line Value"; Rec.LineValue)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total line value after discount.';
                }
                field("Quantity Fulfilled"; Rec.QuantityFulfilled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity fulfilled so far.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fulfilment status of this line.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any line-specific notes.';
                }
            }
        }
    }
}
