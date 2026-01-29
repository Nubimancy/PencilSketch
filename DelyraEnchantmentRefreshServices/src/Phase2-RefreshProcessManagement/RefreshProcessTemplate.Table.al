namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.EnchantRefresh.CoreModel;

table 60010 "Refresh Process Template"
{
    Caption = 'Refresh Process Template';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this refresh process template.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of this refresh process template.';
        }
        field(10; "Enchantment Type Code"; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = "Enchantment Type".Code;
            ToolTip = 'Specifies the enchantment type this template is designed for.';
        }
        field(11; "Refresh Method"; Enum "Refresh Method")
        {
            Caption = 'Refresh Method';
            ToolTip = 'Specifies the refresh method used by this template.';
        }
        field(20; "Total Steps"; Integer)
        {
            CalcFormula = count("Refresh Process Step" where("Template Code" = field("Code")));
            Caption = 'Total Steps';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the total number of steps in this template.';
        }
        field(21; "Estimated Duration (Days)"; Integer)
        {
            Caption = 'Estimated Duration (Days)';
            MinValue = 0;
            ToolTip = 'Specifies the estimated total duration in days for the complete refresh process.';
        }
        field(30; "Rush Capable"; Boolean)
        {
            Caption = 'Rush Capable';
            ToolTip = 'Specifies whether this template supports rush processing.';
        }
        field(31; "Rush Duration (Days)"; Integer)
        {
            Caption = 'Rush Duration (Days)';
            MinValue = 0;
            ToolTip = 'Specifies the estimated duration in days when rush processing is applied.';
        }
        field(32; "Rush Premium Multiplier"; Decimal)
        {
            Caption = 'Rush Premium Multiplier';
            DecimalPlaces = 2 : 2;
            InitValue = 1.5;
            ToolTip = 'Specifies the pricing multiplier applied for rush processing (e.g., 1.5 = 50% premium).';
        }
        field(40; "Requires Lunar Alignment"; Boolean)
        {
            Caption = 'Requires Lunar Alignment';
            ToolTip = 'Specifies whether this template requires specific lunar alignment for optimal quality.';
        }
        field(50; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this template is active and available for use.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(EnchantTypeKey; "Enchantment Type Code", "Refresh Method")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Refresh Method")
        {
        }
    }
}
