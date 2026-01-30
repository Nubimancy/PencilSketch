namespace Nubimancy.CreatureCare.Tracking;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56004 "Creature Behavioral Log"
{
    Caption = 'Creature Behavioral Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this behavioral log record.';
            AutoIncrement = true;
        }
        field(2; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource number of the creature.';
            TableRelation = Resource."No.";
        }
        field(3; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the creature.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(10; "Observation Date"; Date)
        {
            Caption = 'Observation Date';
            ToolTip = 'Specifies the date of the behavioral observation.';
        }
        field(11; "Observation Time"; Time)
        {
            Caption = 'Observation Time';
            ToolTip = 'Specifies the time of the behavioral observation.';
        }
        field(12; "Behavioral State"; Enum "Behavioral State")
        {
            Caption = 'Behavioral State';
            ToolTip = 'Specifies the behavioral state observed.';
        }
        field(20; "Stress Level"; Integer)
        {
            Caption = 'Stress Level';
            ToolTip = 'Specifies the observed stress level (0-10).';
            MinValue = 0;
            MaxValue = 10;
        }
        field(21; "Social Interaction"; Text[100])
        {
            Caption = 'Social Interaction';
            ToolTip = 'Specifies the social interaction behavior observed.';
        }
        field(22; "Enrichment Response"; Text[100])
        {
            Caption = 'Enrichment Response';
            ToolTip = 'Specifies the creature response to enrichment activities.';
        }
        field(23; "Temperament Notes"; Text[250])
        {
            Caption = 'Temperament Notes';
            ToolTip = 'Specifies observations about the creature temperament.';
        }
        field(30; "Observation Notes"; Text[250])
        {
            Caption = 'Observation Notes';
            ToolTip = 'Specifies detailed notes about the behavioral observation.';
        }
        field(40; "Lunar Phase"; Text[50])
        {
            Caption = 'Lunar Phase';
            ToolTip = 'Specifies the lunar phase at the time of observation.';
        }
        field(41; "Moon Name"; Text[50])
        {
            Caption = 'Moon Name';
            ToolTip = 'Specifies the relevant moon name during observation.';
        }
        field(42; "Lunar Triggered"; Boolean)
        {
            Caption = 'Lunar Triggered';
            ToolTip = 'Specifies whether the behavioral change was triggered by lunar cycle.';
        }
        field(50; "Observer"; Text[100])
        {
            Caption = 'Observer';
            ToolTip = 'Specifies the person who recorded this observation.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ResourceIdx; "Resource No.", "Observation Date")
        {
        }
        key(SpeciesIdx; "Species Code", "Behavioral State")
        {
        }
    }
}
