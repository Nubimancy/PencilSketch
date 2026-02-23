namespace Nubimancy.MultiHabitat.Conservation;

/// <summary>
/// List page for managing yield profiles per species. Allows Weltina's conservation
/// team to define, review, and update ethical harvesting parameters for each
/// species-component combination.
/// </summary>
page 58013 "Species Yield Profile List"
{
    Caption = 'Species Yield Profiles';
    PageType = List;
    SourceTable = "Species Yield Profile";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Profiles)
            {
                field(SpeciesCode; Rec.SpeciesCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the species code.';
                }
                field(ComponentType; Rec.ComponentType)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the harvestable component type.';
                }
                field(YieldCadenceDays; Rec.YieldCadenceDays)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the minimum days between harvest cycles.';
                }
                field(MaxAnnualYield; Rec.MaxAnnualYield)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the maximum annual harvest events per creature.';
                }
                field(RequiresVetApproval; Rec.RequiresVetApproval)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies whether veterinary sign-off is required.';
                }
                field(MinimumAgeMonths; Rec.MinimumAgeMonths)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the minimum creature age in months for this harvest.';
                }
                field(SeasonalModifier; Rec.SeasonalModifier)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies seasonal modifiers affecting yield availability.';
                }
                field(EthicalHarvestingNotes; Rec.EthicalHarvestingNotes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies ethical constraints and conservation notes.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(YieldEvents)
            {
                Caption = 'Yield Events';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = History;
                ToolTip = 'View all yield harvest events for the selected species and component.';
                RunObject = page "Creature Yield Event List";
                RunPageLink = SpeciesCode = field(SpeciesCode), ComponentType = field(ComponentType);
            }
        }
    }
}
