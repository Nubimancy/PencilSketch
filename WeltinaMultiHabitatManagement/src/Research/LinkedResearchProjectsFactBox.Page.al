namespace Nubimancy.MultiHabitat.Research;

using Nubimancy.CreatureCare.Research;

page 58011 LinkedResearchProjectsFactBox
{
    ApplicationArea = 'Nubimancy-Conservation';
    Caption = 'Linked Research Projects';
    PageType = ListPart;
    SourceTable = "Research Project Mission";

    layout
    {
        area(Content)
        {
            repeater(Projects)
            {
                field(ResearchProjectNo.; Rec.ResearchProjectNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the research project number.';
                }
                field(MissionRoleDescription; Rec.MissionRoleDescription)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the role this mission plays in the research project.';
                }
                field(LinkedDate; Rec.LinkedDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies when the mission was linked to the project.';
                }
            }
        }
    }
}
