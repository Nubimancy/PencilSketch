namespace Nubimancy.EnchantRefresh.CoreModel;

using Delyra.EnchantmentRefresh;

table 60000 EnchantmentType
{
    Caption = 'Enchantment Type';
    DataClassification = CustomerContent;
    DrillDownPageId = EnchantmentTypeSetup;
    LookupPageId = EnchantmentTypeSetup;

    fields
    {
        field(1; Code; Code[20])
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
        field(10; ExpectedLifespanDays; Integer)
        {
            Caption = 'Expected Lifespan (Days)';
            MinValue = 0;
            ToolTip = 'Specifies the expected number of days before the enchantment degrades to critical levels.';
        }
        field(11; DecayRateFormula; Text[100])
        {
            Caption = 'Decay Rate Formula';
            ToolTip = 'Specifies the decay rate formula (e.g., Linear, Exponential, Stepped) used to predict degradation.';
        }
        field(12; DecayRatePct; Decimal)
        {
            Caption = 'Decay Rate %';
            DecimalPlaces = 2 : 5;
            ToolTip = 'Specifies the daily decay rate percentage for this enchantment type.';
        }
        field(20; DefaultRefreshMethod; Enum RefreshMethod)
        {
            Caption = 'Default Refresh Method';
            ToolTip = 'Specifies the default refresh method for this enchantment type when degradation is moderate.';
        }
        field(21; CriticalRefreshMethod; Enum RefreshMethod)
        {
            Caption = 'Critical Refresh Method';
            ToolTip = 'Specifies the refresh method required when degradation reaches critical level.';
        }
        field(30; RequiresLunarAlignment; Boolean)
        {
            Caption = 'Requires Lunar Alignment';
            ToolTip = 'Specifies whether this enchantment type requires specific lunar alignment for optimal refresh quality.';
        }
        field(31; OptimalMoonPhase; Text[50])
        {
            Caption = 'Optimal Moon Phase';
            ToolTip = 'Specifies the optimal moon phase for refreshing this enchantment type (e.g., Full Moon Silvara).';
        }
        field(40; Category; Text[50])
        {
            Caption = 'Category';
            ToolTip = 'Specifies the enchantment category (e.g., Alchemical, Elemental, Protective, Structural).';
        }
        field(50; FullThresholdPct; Decimal)
        {
            Caption = 'Full Threshold %';
            InitValue = 90;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Full. Default is 90%.';
        }
        field(51; ModerateThresholdPct; Decimal)
        {
            Caption = 'Moderate Threshold %';
            InitValue = 70;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Moderate. Default is 70%.';
        }
        field(52; LowThresholdPct; Decimal)
        {
            Caption = 'Low Threshold %';
            InitValue = 50;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Low. Default is 50%.';
        }
        field(53; CriticalThresholdPct; Decimal)
        {
            Caption = 'Critical Threshold %';
            InitValue = 30;
            ToolTip = 'Specifies the effectiveness percentage at or above which the enchantment is considered Critical. Default is 30%.';
        }
        field(60; ActiveMeasurements; Integer)
        {
            CalcFormula = count(DegradationMeasurement where(EnchantmentTypeCode = field(Code)));
            Caption = 'Active Measurements';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of active degradation measurements for this enchantment type.';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(CategoryKey; Category)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, Category)
        {
        }
        fieldgroup(Brick; Code, Description, ExpectedLifespanDays, DefaultRefreshMethod)
        {
        }
    }

    /// Returns the degradation level based on the given effectiveness percentage.
    procedure GetDegradationLevel(EffectivenessPct: Decimal): Enum DegradationLevel
    var
        IntEvents: Codeunit IntegrationEvents;
        FullStrength: Decimal;
        Diminished: Decimal;
        CriticallyLow: Decimal;
        IsHandled: Boolean;
    begin
        FullStrength := Rec.FullThresholdPct;
        Diminished := Rec.ModerateThresholdPct;
        CriticallyLow := Rec.CriticalThresholdPct;

        IntEvents.OnBeforeGetPotencyThresholds(Rec.Code, FullStrength, Diminished, CriticallyLow, IsHandled);

        if EffectivenessPct >= FullStrength then
            exit(DegradationLevel::Full);
        if EffectivenessPct >= Diminished then
            exit(DegradationLevel::Moderate);
        if EffectivenessPct >= Rec.LowThresholdPct then
            exit(DegradationLevel::Low);
        if EffectivenessPct >= CriticallyLow then
            exit(DegradationLevel::Critical);
        exit(DegradationLevel::Failed);
    end;

    /// Validates potency percentage and sets status.
    procedure ValidatePotency(ItemNo: Code[20]; var PotencyPct: Decimal; var Status: Enum "Enchantment Potency Status")
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeValidatePotency(ItemNo, PotencyPct, Status, IsHandled);
        if IsHandled then
            exit;

        // Default validation: ensure 0-100 range
        if PotencyPct < 0 then
            PotencyPct := 0;
        if PotencyPct > 100 then
            PotencyPct := 100;

        // Set status based on thresholds
        if PotencyPct >= Rec.FullThresholdPct then
            Status := Status::FullStrength
        else if PotencyPct >= Rec.ModerateThresholdPct then
            Status := Status::Diminished
        else
            Status := Status::CriticallyLow;

        IntEvents.OnAfterValidatePotency(ItemNo, PotencyPct, Status);
    end;
}
