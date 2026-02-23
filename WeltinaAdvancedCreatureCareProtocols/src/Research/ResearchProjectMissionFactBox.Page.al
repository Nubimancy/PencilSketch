namespace Nubimancy.CreatureCare.Research;

using Nubimancy.MultiHabitat.Warden;

page 56013 ResearchProjectMissionFactBox
{
    ApplicationArea = 'Nubimancy-Conservation';
    Caption = 'Linked Warden Missions';
    PageType = ListPart;
    SourceTable = "Research Project Mission";

    layout
    {
        area(Content)
        {
            repeater(Missions)
            {
                field(WardenMissionNo.; Rec.WardenMissionNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the warden mission number.';
                }
                field(MissionRoleDescription; Rec.MissionRoleDescription)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the role this mission plays in the research project.';
                }
                field(LinkedDate; Rec.LinkedDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies when this mission was linked to the project.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(LinkMission)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Link Mission';
                Image = Link;
                ToolTip = 'Creates a new link between this research project and a warden mission.';

                trigger OnAction()
                var
                    ResearchProjectMission: Record "Research Project Mission";
                begin
                    ResearchProjectMission.Init();
                    ResearchProjectMission.ResearchProjectNo. := Rec.ResearchProjectNo.;
                    ResearchProjectMission.LinkedDate := Today();
                    ResearchProjectMission.Insert(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
