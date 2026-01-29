namespace Nubimancy.CoreFoundation.Lunar;

codeunit 80041 "Business Impact Calculator"
{
    /// Generates business impact alerts for a given date based on lunar conditions.
    procedure GenerateAlerts(TargetDate: Date)
    var
        LunarCycleEngine: Codeunit "Lunar Cycle Engine";
        SilvaraPhase: Enum "Cycle Phase";
        CoprusPhase: Enum "Cycle Phase";
    begin
        SilvaraPhase := LunarCycleEngine.CalculatePhase(TargetDate, "Moon Type"::Silvara);
        CoprusPhase := LunarCycleEngine.CalculatePhase(TargetDate, "Moon Type"::Coprus);

        CheckRouteDanger(TargetDate, SilvaraPhase, CoprusPhase);
        CheckIngredientAvailability(TargetDate, SilvaraPhase, CoprusPhase);
        CheckCreatureBehavior(TargetDate, SilvaraPhase, CoprusPhase);
        CheckMagicalPotency(TargetDate, SilvaraPhase, CoprusPhase);
    end;

    local procedure CheckRouteDanger(TargetDate: Date; SilvaraPhase: Enum "Cycle Phase"; CoprusPhase: Enum "Cycle Phase")
    begin
        // Dual new moon = high route danger (darkness, creature activity)
        if (SilvaraPhase = "Cycle Phase"::New) and (CoprusPhase = "Cycle Phase"::New) then
            CreateAlert(TargetDate, "Business Impact Type"::RouteDanger, 3,
                'Dual dark moon - extreme route danger. Avoid non-essential caravan travel.',
                SilvaraPhase, CoprusPhase, 'Nubimancy-Logistics');

        // Single new moon = moderate route danger
        if (SilvaraPhase = "Cycle Phase"::New) xor (CoprusPhase = "Cycle Phase"::New) then
            CreateAlert(TargetDate, "Business Impact Type"::RouteDanger, 2,
                'Single dark moon - elevated route danger. Exercise caution on caravan routes.',
                SilvaraPhase, CoprusPhase, 'Nubimancy-Logistics');
    end;

    local procedure CheckIngredientAvailability(TargetDate: Date; SilvaraPhase: Enum "Cycle Phase"; CoprusPhase: Enum "Cycle Phase")
    var
        IngredientAvailability: Record "Ingredient Availability";
    begin
        IngredientAvailability.SetRange("Required Moon Type", "Moon Type"::Silvara);
        IngredientAvailability.SetRange("Required Phase", SilvaraPhase);
        if not IngredientAvailability.IsEmpty() then
            CreateAlert(TargetDate, "Business Impact Type"::IngredientAvailability, 1,
                StrSubstNo('Silvara %1 phase - lunar-dependent ingredients now available for harvest.', SilvaraPhase),
                SilvaraPhase, CoprusPhase, 'Nubimancy-Workshop');
    end;

    local procedure CheckCreatureBehavior(TargetDate: Date; SilvaraPhase: Enum "Cycle Phase"; CoprusPhase: Enum "Cycle Phase")
    begin
        // Full moons affect creature behavior
        if (SilvaraPhase = "Cycle Phase"::Full) or (CoprusPhase = "Cycle Phase"::Full) then
            CreateAlert(TargetDate, "Business Impact Type"::CreatureBehavior, 2,
                'Full moon active - increased creature activity. Adjust care protocols.',
                SilvaraPhase, CoprusPhase, 'Nubimancy-Conservation');
    end;

    local procedure CheckMagicalPotency(TargetDate: Date; SilvaraPhase: Enum "Cycle Phase"; CoprusPhase: Enum "Cycle Phase")
    begin
        // Dual full moon = maximum magical potency
        if (SilvaraPhase = "Cycle Phase"::Full) and (CoprusPhase = "Cycle Phase"::Full) then
            CreateAlert(TargetDate, "Business Impact Type"::MagicalPotency, 1,
                'Dual full moon - peak magical potency. Optimal window for high-value enchantments.',
                SilvaraPhase, CoprusPhase, 'Nubimancy-Workshop');
    end;

    local procedure CreateAlert(AlertDate: Date; ImpactType: Enum "Business Impact Type"; Severity: Integer; Description: Text[250]; SilvaraPhase: Enum "Cycle Phase"; CoprusPhase: Enum "Cycle Phase"; AppAreaFilter: Text[100])
    var
        BusinessImpactAlert: Record "Business Impact Alert";
    begin
        // Avoid duplicate alerts for same date and impact type
        BusinessImpactAlert.SetRange("Alert Date", AlertDate);
        BusinessImpactAlert.SetRange("Impact Type", ImpactType);
        if not BusinessImpactAlert.IsEmpty() then
            exit;

        BusinessImpactAlert.Init();
        BusinessImpactAlert."Alert Date" := AlertDate;
        BusinessImpactAlert."Impact Type" := ImpactType;
        BusinessImpactAlert.Severity := Severity;
        BusinessImpactAlert.Description := Description;
        BusinessImpactAlert."Silvara Phase" := SilvaraPhase;
        BusinessImpactAlert."Coprus Phase" := CoprusPhase;
        BusinessImpactAlert."Application Area Filter" := AppAreaFilter;
        BusinessImpactAlert.Insert(true);
    end;
}
