namespace Nubimancy.MultiHabitat.Warden;

using Nubimancy.MultiHabitat.Research;
using Nubimancy.CreatureCare.Research;

pageextension 58011 WardenMissionResearchExt extends "Warden Mission Management"
{
    layout
    {
        addlast(FactBoxes)
        {
            part(LinkedResearchProjects; LinkedResearchProjectsFactBox)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Linked Research Projects';
                SubPageLink = WardenMissionNo. = field("Mission No.");
            }
        }
    }
}
