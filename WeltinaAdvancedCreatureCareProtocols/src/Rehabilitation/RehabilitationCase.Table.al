namespace Nubimancy.CreatureCare.Rehabilitation;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56011 RehabilitationCase
{
    Caption = 'Rehabilitation Case';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CaseNo.; Code[20])
        {
            Caption = 'Case No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this rehabilitation case.';
        }
        field(2; CreatureNo.; Code[20])
        {
            Caption = 'Creature No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the creature under rehabilitation.';
        }
        field(3; AssignedWarden; Code[20])
        {
            Caption = 'Assigned Warden';
            ToolTip = 'Specifies the guild member code of the warden responsible for this case.';
        }
        field(10; RehabStage; Enum RehabStage)
        {
            Caption = 'Rehab Stage';
            ToolTip = 'Specifies the current stage of the rehabilitation workflow.';
        }
        field(11; RehabGoal; Text[250])
        {
            Caption = 'Rehab Goal';
            ToolTip = 'Specifies the rehabilitation objective for this creature (e.g., release to wild, permanent sanctuary placement).';
        }
        field(20; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the date this rehabilitation case was opened.';
        }
        field(21; TargetReleaseDate; Date)
        {
            Caption = 'Target Release Date';
            ToolTip = 'Specifies the target date for discharge or release assessment.';
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Open,OnHold,Discharged,Cancelled;
            OptionCaption = 'Open,On Hold,Discharged,Cancelled';
            ToolTip = 'Specifies the overall status of this rehabilitation case.';
        }
        field(40; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            TableRelation = "Species Profile"."Species Code";
            ToolTip = 'Specifies the species of the creature being rehabilitated.';
        }
        field(50; AdmissionNotes; Text[250])
        {
            Caption = 'Admission Notes';
            ToolTip = 'Specifies notes recorded at intake describing the creature''s condition on arrival.';
        }
    }

    keys
    {
        key(PK; CaseNo.)
        {
            Clustered = true;
        }
        key(CreatureKey; CreatureNo., Status)
        {
        }
        key(WardenKey; AssignedWarden)
        {
        }
        key(StageKey; RehabStage, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CaseNo., CreatureNo., RehabStage, Status)
        {
        }
    }
}
