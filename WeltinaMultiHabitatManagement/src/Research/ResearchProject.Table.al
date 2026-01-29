namespace Nubimancy.MultiHabitat.Research;

using Nubimancy.MultiHabitat.Education;

table 58009 "Research Project"
{
    Caption = 'Research Project';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this research project.';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the research project.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the research project.';
        }
        field(10; "Partner Institution"; Text[100])
        {
            Caption = 'Partner Institution';
            ToolTip = 'Specifies the partner institution for this research.';
        }
        field(11; "Partnership Code"; Code[20])
        {
            Caption = 'Partnership Code';
            TableRelation = "Educational Partnership".Code;
            ToolTip = 'Specifies the educational partnership linked to this project.';
        }
        field(20; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the project start date.';
        }
        field(21; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the expected project end date.';
        }
        field(22; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = " ",Proposed,Active,OnHold,Completed,Cancelled;
            OptionCaption = ' ,Proposed,Active,On Hold,Completed,Cancelled';
            ToolTip = 'Specifies the current status of this research project.';
        }
        field(30; "Research Focus"; Text[100])
        {
            Caption = 'Research Focus';
            ToolTip = 'Specifies the primary research focus area.';
        }
        field(31; "Species Focus"; Text[100])
        {
            Caption = 'Species Focus';
            ToolTip = 'Specifies the species being studied.';
        }
        field(40; "Total Milestones"; Integer)
        {
            Caption = 'Total Milestones';
            MinValue = 0;
            ToolTip = 'Specifies the total number of project milestones.';
        }
        field(41; "Completed Milestones"; Integer)
        {
            Caption = 'Completed Milestones';
            MinValue = 0;
            ToolTip = 'Specifies the number of completed milestones.';
        }
        field(42; "Current Milestone"; Text[100])
        {
            Caption = 'Current Milestone';
            ToolTip = 'Specifies the current active milestone.';
        }
        field(50; "No. of Publications"; Integer)
        {
            Caption = 'No. of Publications';
            Editable = false;
            ToolTip = 'Specifies the number of publications from this project.';
            FieldClass = FlowField;
            CalcFormula = count("Research Publication" where("Project Code" = field("Code")));
        }
        field(60; "Data Sharing Enabled"; Boolean)
        {
            Caption = 'Data Sharing Enabled';
            ToolTip = 'Specifies whether data sharing is enabled with partner institutions.';
        }
        field(61; "Data Sharing Notes"; Text[250])
        {
            Caption = 'Data Sharing Notes';
            ToolTip = 'Specifies data sharing terms and conditions.';
        }
        field(70; "Lead Researcher"; Text[100])
        {
            Caption = 'Lead Researcher';
            ToolTip = 'Specifies the lead researcher for this project.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(StatusKey; Status)
        {
        }
        key(PartnershipKey; "Partnership Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, Status)
        {
        }
    }
}
