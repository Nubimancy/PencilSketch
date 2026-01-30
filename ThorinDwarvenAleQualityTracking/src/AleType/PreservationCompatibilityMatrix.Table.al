namespace Nubimancy.AleQuality.AleType;

table 62014 "Preservation Compat. Matrix"
{
    Caption = 'Preservation Compatibility Matrix';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Ale Type Code"; Code[20])
        {
            Caption = 'Ale Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Ale Type Profile".Code;
            ToolTip = 'Specifies the ale type for this compatibility entry.';
        }
        field(2; "Enchantment Type"; Text[50])
        {
            Caption = 'Enchantment Type';
            ToolTip = 'Specifies the preservation enchantment type.';
        }
        field(10; "Effectiveness %"; Decimal)
        {
            Caption = 'Effectiveness %';
            ToolTip = 'Specifies the baseline preservation effectiveness for this ale type and enchantment combination.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(11; "Compatibility Rating"; Text[20])
        {
            Caption = 'Compatibility Rating';
            ToolTip = 'Specifies the overall compatibility rating (e.g., Excellent, Good, Adequate, Poor).';
        }
        field(20; "Degradation Modifier"; Decimal)
        {
            Caption = 'Degradation Modifier';
            ToolTip = 'Specifies the degradation rate modifier for this combination. Lower is better.';
            DecimalPlaces = 2;
            MinValue = 0;
        }
        field(30; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any special notes about this enchantment and ale type combination.';
        }
        field(31; Recommended; Boolean)
        {
            Caption = 'Recommended';
            ToolTip = 'Specifies whether this enchantment type is the recommended choice for this ale type.';
        }
    }

    keys
    {
        key(PK; "Ale Type Code", "Enchantment Type")
        {
            Clustered = true;
        }
    }
}
