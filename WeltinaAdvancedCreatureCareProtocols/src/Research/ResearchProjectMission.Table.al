namespace Nubimancy.CreatureCare.Research;

using Nubimancy.MultiHabitat.Research;
using Nubimancy.MultiHabitat.Warden;

table 56013 ResearchProjectMission
{
    Caption = 'Research Project Mission';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ResearchProjectNo.; Code[20])
        {
            Caption = 'Research Project No.';
            NotBlank = true;
            TableRelation = "Research Project".Code;
            ToolTip = 'Specifies the research project linked to this warden mission.';
        }
        field(2; WardenMissionNo.; Code[20])
        {
            Caption = 'Warden Mission No.';
            NotBlank = true;
            TableRelation = "Warden Mission".MissionNo.;
            ToolTip = 'Specifies the warden mission linked to this research project.';
        }
        field(10; MissionRoleDescription; Text[250])
        {
            Caption = 'Mission Role Description';
            ToolTip = 'Specifies how this warden mission contributes to the research project (e.g., field data collection, specimen acquisition, survey support).';
        }
        field(20; LinkedDate; Date)
        {
            Caption = 'Linked Date';
            ToolTip = 'Specifies the date this mission-project association was recorded.';
        }
    }

    keys
    {
        key(PK; ResearchProjectNo., WardenMissionNo.)
        {
            Clustered = true;
        }
        key(MissionKey; WardenMissionNo.)
        {
        }
    }
}
