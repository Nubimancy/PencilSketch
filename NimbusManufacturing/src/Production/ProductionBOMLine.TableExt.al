namespace Nubimancy.Manufacturing.Production;

tableextension 83013 "Production BOM Line" extends "Production BOM Line"
{
    fields
    {
        field(83010; "Substitute Item No."; Code[20])
        {
            Caption = 'Substitute Item No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies an alternative item that can be substituted for this BOM component.';
            TableRelation = Item."No.";
        }
        field(83011; "Substitute Effectiveness Pct"; Decimal)
        {
            Caption = 'Substitute Effectiveness %';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the effectiveness percentage when using the substitute item (0-100%).';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 0 : 2;
        }
        field(83012; "Magical Property Inheritance"; Boolean)
        {
            Caption = 'Magical Property Inheritance';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this component inherits magical properties from the parent item.';
        }
    }
}
