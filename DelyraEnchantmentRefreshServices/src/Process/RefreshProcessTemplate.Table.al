namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.EnchantRefresh.CoreModel;

table 60010 RefreshProcessTemplate
{
    Caption = 'Refresh Process Template';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Code; Code[20])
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
        field(10; EnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type this template is designed for.';
        }
        field(11; RefreshMethod; Enum RefreshMethod)
        {
            Caption = 'Refresh Method';
            ToolTip = 'Specifies the refresh method used by this template.';
        }
        field(20; TotalSteps; Integer)
        {
            CalcFormula = count(RefreshProcessStep where(TemplateCode = field(Code)));
            Caption = 'Total Steps';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the total number of steps in this template.';
        }
        field(21; EstimatedDurationDays; Integer)
        {
            Caption = 'Estimated Duration (Days)';
            MinValue = 0;
            ToolTip = 'Specifies the estimated total duration in days for the complete refresh process.';
        }
        field(30; RushCapable; Boolean)
        {
            Caption = 'Rush Capable';
            ToolTip = 'Specifies whether this template supports rush processing.';
        }
        field(31; RushDurationDays; Integer)
        {
            Caption = 'Rush Duration (Days)';
            MinValue = 0;
            ToolTip = 'Specifies the estimated duration in days when rush processing is applied.';
        }
        field(32; RushPremiumMultiplier; Decimal)
        {
            Caption = 'Rush Premium Multiplier';
            DecimalPlaces = 2 : 2;
            InitValue = 1.5;
            ToolTip = 'Specifies the pricing multiplier applied for rush processing (e.g., 1.5 = 50% premium).';
        }
        field(40; RequiresLunarAlignment; Boolean)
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
        key(PK; Code)
        {
            Clustered = true;
        }
        key(EnchantTypeKey; EnchantmentTypeCode, RefreshMethod)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, RefreshMethod)
        {
        }
    }
}
