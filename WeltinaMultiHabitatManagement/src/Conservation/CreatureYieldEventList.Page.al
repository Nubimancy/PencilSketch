namespace Nubimancy.MultiHabitat.Conservation;

/// <summary>
/// List page for reviewing yield history by creature or species. Allows Weltina's
/// conservation and harvesting teams to audit actual yields against species profiles
/// and confirm adherence to ethical harvesting schedules.
/// </summary>
page 58014 "Creature Yield Event List"
{
    Caption = 'Creature Yield Events';
    PageType = List;
    SourceTable = "Creature Yield Event";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Events)
            {
                field(EventNo; Rec.EventNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique event number.';
                }
                field(CreatureNo; Rec.CreatureNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the individual creature code.';
                }
                field(SpeciesCode; Rec.SpeciesCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the species code.';
                }
                field(ComponentType; Rec.ComponentType)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the harvested component type.';
                }
                field(YieldDate; Rec.YieldDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the harvest event occurred.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the quantity of component harvested.';
                }
                field(QualityGrade; Rec.QualityGrade)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the quality grade of the harvested component.';
                }
                field(HarvestedBy; Rec.HarvestedBy)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies who performed the harvest.';
                }
                field(VetApprovalNo; Rec.VetApprovalNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the veterinary approval reference number.';
                }
                field(LinkedItemNo; Rec.LinkedItemNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the BC Item number linked for inventory tracking.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies notes about this harvest event.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(YieldProfile)
            {
                Caption = 'Species Yield Profile';
                ApplicationArea = 'Nubimancy-Conservation';
                Image = ItemSubstitution;
                ToolTip = 'Open the yield profile for the selected species and component.';
                RunObject = page "Species Yield Profile List";
                RunPageLink = SpeciesCode = field(SpeciesCode), ComponentType = field(ComponentType);
            }
        }
    }
}
