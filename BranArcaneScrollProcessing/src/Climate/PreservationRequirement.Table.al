namespace Nubimancy.ArcaneScroll.Climate;

table 51001 "Preservation Requirement"
{
    Caption = 'Preservation Requirement';
    DataClassification = CustomerContent;
    LookupPageId = "Preservation Requirement Setup";
    DrillDownPageId = "Preservation Requirement Setup";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number for this preservation requirement.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item that requires preservation.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(3; "Climate Zone Code"; Code[20])
        {
            Caption = 'Climate Zone Code';
            ToolTip = 'Specifies the climate zone this preservation requirement applies to.';
            DataClassification = CustomerContent;
            TableRelation = "Climate Zone".Code;
        }
        field(4; "Preservation Type"; Enum "Preservation Type")
        {
            Caption = 'Preservation Type';
            ToolTip = 'Specifies the type of preservation required for this item in the specified climate zone.';
            DataClassification = CustomerContent;
        }
        field(5; "Degradation Rate Per Month"; Decimal)
        {
            Caption = 'Degradation Rate Per Month';
            ToolTip = 'Specifies the monthly degradation rate percentage for preservation effectiveness in a compatible climate.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(6; "Incompatible Degradation Rate"; Decimal)
        {
            Caption = 'Incompatible Degradation Rate';
            ToolTip = 'Specifies the monthly degradation rate percentage when stored in an incompatible climate.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(7; "Renewal Threshold Pct"; Decimal)
        {
            Caption = 'Renewal Threshold %';
            ToolTip = 'Specifies the effectiveness percentage below which preservation renewal is recommended.';
            DataClassification = CustomerContent;
            InitValue = 90;
            MinValue = 0;
            MaxValue = 100;
        }
        field(8; "Critical Threshold Pct"; Decimal)
        {
            Caption = 'Critical Threshold %';
            ToolTip = 'Specifies the effectiveness percentage below which preservation is considered critical.';
            DataClassification = CustomerContent;
            InitValue = 50;
            MinValue = 0;
            MaxValue = 100;
        }
        field(9; "Material Cost Per Unit"; Decimal)
        {
            Caption = 'Material Cost Per Unit';
            ToolTip = 'Specifies the cost of preservation materials per unit per month.';
            DataClassification = CustomerContent;
        }
        field(10; "Is Compatible"; Boolean)
        {
            Caption = 'Is Compatible';
            ToolTip = 'Specifies whether this item-climate combination is compatible for storage.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ItemClimate; "Item No.", "Climate Zone Code") { }
    }
}
