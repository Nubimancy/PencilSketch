namespace Nubimancy.MultiHabitat.Conservation;

/// <summary>
/// Maps a species to its harvestable components with yield cadence, seasonal modifiers,
/// and ethical harvesting notes. Provides the baseline for data-driven sustainable
/// harvesting schedules and is referenced by CreatureYieldEvent for actual yield tracking.
/// </summary>
table 58013 SpeciesYieldProfile
{
    Caption = 'Species Yield Profile';
    DataClassification = CustomerContent;
    DrillDownPageId = "Species Yield Profile List";
    LookupPageId = "Species Yield Profile List";

    fields
    {
        field(1; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            NotBlank = true;
            ToolTip = 'Specifies the species this yield profile applies to.';
        }
        field(2; ComponentType; Code[30])
        {
            Caption = 'Component Type';
            NotBlank = true;
            ToolTip = 'Specifies the harvestable component type (e.g., Feathers, Scales, Venom, Resin).';
        }
        field(10; YieldCadenceDays; Integer)
        {
            Caption = 'Yield Cadence (Days)';
            MinValue = 1;
            ToolTip = 'Specifies the minimum number of days between ethical harvest cycles for this species and component.';
        }
        field(11; SeasonalModifier; Text[100])
        {
            Caption = 'Seasonal Modifier';
            ToolTip = 'Specifies how seasonal changes affect yield availability or quantity (e.g., "Summer yield +25%, Winter: no harvest").';
        }
        field(20; MaxAnnualYield; Integer)
        {
            Caption = 'Max Annual Yield';
            MinValue = 0;
            ToolTip = 'Specifies the maximum number of harvest events permitted per year per individual creature.';
        }
        field(21; EthicalHarvestingNotes; Text[250])
        {
            Caption = 'Ethical Harvesting Notes';
            ToolTip = 'Specifies ethical constraints, welfare requirements, or conservation notes relevant to harvesting this component.';
        }
        field(30; RequiresVetApproval; Boolean)
        {
            Caption = 'Requires Vet Approval';
            ToolTip = 'Specifies whether each harvest event requires veterinary sign-off before proceeding.';
        }
        field(31; MinimumAgeMonths; Integer)
        {
            Caption = 'Minimum Age (Months)';
            MinValue = 0;
            ToolTip = 'Specifies the minimum creature age in months before this component can be ethically harvested.';
        }
    }

    keys
    {
        key(PK; SpeciesCode, ComponentType)
        {
            Clustered = true;
        }
        key(SpeciesKey; SpeciesCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; SpeciesCode, ComponentType, YieldCadenceDays, MaxAnnualYield)
        {
        }
        fieldgroup(Brick; SpeciesCode, ComponentType, YieldCadenceDays, MaxAnnualYield)
        {
        }
    }
}
