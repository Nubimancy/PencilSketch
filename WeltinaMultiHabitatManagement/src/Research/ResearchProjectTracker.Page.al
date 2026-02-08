namespace Nubimancy.MultiHabitat.Research;

page 58009 "Research Project Tracker"
{
    ApplicationArea = All;
    Caption = 'Research Project Tracker';
    PageType = List;
    AboutTitle = 'About Research Projects';
    AboutText = 'Monitor research projects with partner institutions, tracking milestones, publications, species focus, and data sharing. Supports collaborative scientific research to advance conservation knowledge and practices.';
    SourceTable = "Research Project";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the project code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the project name.';
                }
                field("Partner Institution"; Rec."Partner Institution")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the partner institution.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the project status.';
                }
                field("Research Focus"; Rec."Research Focus")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the research focus.';
                }
                field("Species Focus"; Rec."Species Focus")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date.';
                }
                field("Total Milestones"; Rec."Total Milestones")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total milestones.';
                }
                field("Completed Milestones"; Rec."Completed Milestones")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies completed milestones.';
                }
                field("Current Milestone"; Rec."Current Milestone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current milestone.';
                }
                field("No. of Publications"; Rec."No. of Publications")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of publications.';
                }
                field("Lead Researcher"; Rec."Lead Researcher")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lead researcher.';
                }
                field("Data Sharing Enabled"; Rec."Data Sharing Enabled")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether data sharing is enabled.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Publications)
            {
                ApplicationArea = All;
                Caption = 'Publications';
                Image = Documents;
                ToolTip = 'View publications for this project.';
                RunObject = page "Research Publications";
                RunPageLink = "Project Code" = field("Code");
            }
        }
    }
}
