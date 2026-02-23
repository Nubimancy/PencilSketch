namespace Nubimancy.EnchantRefresh.BulkInstitutional;

using Nubimancy.EnchantRefresh.CoreModel;

table 60018 BulkOrderLine
{
    Caption = 'Bulk Order Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; OrderNo; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = BulkOrderHeader.OrderNo;
            ToolTip = 'Specifies the bulk order this line belongs to.';
        }
        field(2; LineNo; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the sequence number of this line within the bulk order.';
        }
        field(10; EnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type';
            DataClassification = CustomerContent;
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type being ordered on this line.';
        }
        field(11; EnchantmentTypeDescription; Text[100])
        {
            Caption = 'Enchantment Type Description';
            CalcFormula = lookup(EnchantmentType.Description where(Code = field(EnchantmentTypeCode)));
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the description of the enchantment type.';
        }
        field(20; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the quantity of this enchantment type ordered.';

            trigger OnValidate()
            begin
                RecalculateLineValue();
            end;
        }
        field(21; UnitPrice; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the standard unit price before volume discount.';

            trigger OnValidate()
            begin
                RecalculateLineValue();
            end;
        }
        field(22; LineDiscountPercent; Decimal)
        {
            Caption = 'Line Discount %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the discount percentage applied to this line from the assigned pricing tier.';

            trigger OnValidate()
            begin
                RecalculateLineValue();
            end;
        }
        field(23; LineValue; Decimal)
        {
            Caption = 'Line Value';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the total value for this line after applying the discount.';
        }
        field(30; Status; Enum BulkOrderLineStatus)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the fulfilment status of this order line.';
        }
        field(40; QuantityFulfilled; Decimal)
        {
            Caption = 'Quantity Fulfilled';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Editable = false;
            MinValue = 0;
            ToolTip = 'Specifies the quantity of this line that has been fulfilled so far.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any notes specific to this order line.';
        }
    }

    keys
    {
        key(PK; OrderNo, LineNo)
        {
            Clustered = true;
        }
        key(EnchantmentKey; EnchantmentTypeCode)
        {
        }
    }

    local procedure RecalculateLineValue()
    var
        Header: Record BulkOrderHeader;
        DiscountFactor: Decimal;
    begin
        DiscountFactor := 1 - (Rec.LineDiscountPercent / 100);
        Rec.LineValue := Rec.Quantity * Rec.UnitPrice * DiscountFactor;

        // Propagate value change to header total
        if Header.Get(Rec.OrderNo) then
            Header.RecalculateTotalValue();
    end;
}
