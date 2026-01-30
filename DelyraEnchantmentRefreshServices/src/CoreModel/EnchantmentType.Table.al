namespace Nubimancy.EnchantRefresh.CoreModel;

table 60000 "Enchantment Type"
{
    Caption = 'Enchantment Type';
    DataClassification = CustomerContent;
    DrillDownPageId = "Enchantment Type Setup";
    LookupPageId = "Enchantment Type Setup";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this enchantment type.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of this enchantment type.';
        }
        field(10; "Expected Lifespan (Days)"; Integer)
        {
            Caption = 'Expected Lifespan (Days)';
            MinValue = 0;
            ToolTip = 'Specifies the expected number of days before the enchantment degrades to critical levels.';
        }
        field(11; "Decay Rate Formula"; Text[100])
        {
            Caption = 'Decay Rate Formula';
            ToolTip = 'Specifies the decay rate formula (e.g., Linear, Exponential, Stepped) used to predict degradation.';
        }
        field(12; "Decay Rate Pct"; Decimal)
        {
            Caption = 'Decay Rate %';
            DecimalPlaces = 2 : 5;
            ToolTip = 'Specifies the daily decay rate percentage for this enchantment type.';
        }
        field(20; "Default Refresh Method"; Enum "Refresh Method")
        {
            Caption = 'Default Refresh Method';
            ToolTip = 'Specifies the default refresh method for this enchantment type when degradation is moderate.';
        }
        field(21; "Critical Refresh Method"; Enum "Refresh Method")
        {
            Caption = 'Critical Refresh Method';
            ToolTip = 'Specifies the refresh method required when degradation reaches critical level.';
        }
        field(30; "Requires Lunar Alignment"; Boolean)
        {
            Caption = 'Requires Lunar Alignment';
            ToolTip = 'Specifies whether this enchantment type requires specific lunar alignment for optimal refresh quality.';
        }
        field(31; "Optimal Moon Phase"; Text[50])
        {
            Caption = 'Optimal Moon Phase';
            ToolTip = 'Specifies the optimal moon phase for refreshing this enchantment type (e.g., Full Moon Silvara).';
        }
        field(40; Category; Text[50])
        {
            Caption = 'Category';
            ToolTip = 'Specifies the enchantment category (e.g., Alchemical, Elemental, Protective, Structural).';
        }
        field(50; "Full Threshold Pct"; Decimal)
        {
            Caption = 'Full Threshold %';
            InitValue = 90;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Full. Default is 90%.';
        }
        field(51; "Moderate Threshold Pct"; Decimal)
        {
            Caption = 'Moderate Threshold %';
            InitValue = 70;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Moderate. Default is 70%.';
        }
        field(52; "Low Threshold Pct"; Decimal)
        {
            Caption = 'Low Threshold %';
            InitValue = 50;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Low. Default is 50%.';
        }
        field(53; "Critical Threshold Pct"; Decimal)
        {
            Caption = 'Critical Threshold %';
            InitValue = 30;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Critical. Default is 30%.';
        }
        field(60; "Active Measurements"; Integer)
        {
            CalcFormula = count("Degradation Measurement" where("Enchantment Type Code" = field("Code")));
            Caption = 'Active Measurements';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of active degradation measurements for this enchantment type.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(CategoryKey; Category)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, Category)
        {
        }
        fieldgroup(Brick; "Code", Description, "Expected Lifespan (Days)", "Default Refresh Method")
        {
        }
    }

    /// Returns the degradation level based on the given effectiveness percentage.
    procedure GetDegradationLevel(EffectivenessPct: Decimal): Enum "Degradation Level"
    begin
        if EffectivenessPct >= "Full Threshold Pct" then
            exit("Degradation Level"::Full);
        if EffectivenessPct >= "Moderate Threshold Pct" then
            exit("Degradation Level"::Moderate);
        if EffectivenessPct >= "Low Threshold Pct" then
            exit("Degradation Level"::Low);
        if EffectivenessPct >= "Critical Threshold Pct" then
            exit("Degradation Level"::Critical);
        exit("Degradation Level"::Failed);
    end;
}
