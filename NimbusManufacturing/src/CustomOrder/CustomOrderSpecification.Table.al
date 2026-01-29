namespace Nubimancy.Manufacturing.CustomOrder;

table 83041 "Custom Order Specification"
{
    Caption = 'Custom Order Specification';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            ToolTip = 'Specifies the custom order number this specification belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Custom Order"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number for this specification.';
            DataClassification = CustomerContent;
        }
        field(10; "Specification Type"; Option)
        {
            Caption = 'Specification Type';
            ToolTip = 'Specifies the type of specification for this line.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Material,Dimension,Finish,Enchantment,Other;
            OptionCaption = ' ,Material,Dimension,Finish,Enchantment,Other';
        }
        field(20; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this specification.';
            DataClassification = CustomerContent;
        }
        field(21; Value; Text[250])
        {
            Caption = 'Value';
            ToolTip = 'Specifies the value or details of this specification.';
            DataClassification = CustomerContent;
        }
        field(30; Mandatory; Boolean)
        {
            Caption = 'Mandatory';
            ToolTip = 'Specifies whether this specification is mandatory for the order.';
            DataClassification = CustomerContent;
        }
        field(40; Verified; Boolean)
        {
            Caption = 'Verified';
            ToolTip = 'Specifies whether this specification has been verified.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Verified then begin
                    if "Verified Date" = 0D then
                        "Verified Date" := Today;
                end else
                    "Verified Date" := 0D;
            end;
        }
        field(41; "Verified Date"; Date)
        {
            Caption = 'Verified Date';
            ToolTip = 'Specifies the date when this specification was verified.';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Order No.", "Line No.")
        {
            Clustered = true;
        }
        key(TypeKey; "Order No.", "Specification Type")
        {
        }
    }
}
