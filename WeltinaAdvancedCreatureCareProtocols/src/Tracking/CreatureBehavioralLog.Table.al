namespace Nubimancy.CreatureCare.Tracking;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56004 CreatureBehavioralLog
{
    Caption = 'Creature Behavioral Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this behavioral log record.';
            AutoIncrement = true;
        }
        field(2; ResourceNo.; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource number of the creature.';
            TableRelation = Resource."No.";
        }
        field(3; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the creature.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(10; ObservationDate; Date)
        {
            Caption = 'Observation Date';
            ToolTip = 'Specifies the date of the behavioral observation.';
        }
        field(11; ObservationTime; Time)
        {
            Caption = 'Observation Time';
            ToolTip = 'Specifies the time of the behavioral observation.';
        }
        field(12; BehavioralState; Enum "Behavioral State")
        {
            Caption = 'Behavioral State';
            ToolTip = 'Specifies the behavioral state observed.';
        }
        field(20; StressLevel; Integer)
        {
            Caption = 'Stress Level';
            ToolTip = 'Specifies the observed stress level (0-10).';
            MinValue = 0;
            MaxValue = 10;
        }
        field(21; SocialInteraction; Text[100])
        {
            Caption = 'Social Interaction';
            ToolTip = 'Specifies the social interaction behavior observed.';
        }
        field(22; EnrichmentResponse; Text[100])
        {
            Caption = 'Enrichment Response';
            ToolTip = 'Specifies the creature response to enrichment activities.';
        }
        field(23; TemperamentNotes; Text[250])
        {
            Caption = 'Temperament Notes';
            ToolTip = 'Specifies observations about the creature temperament.';
        }
        field(30; ObservationNotes; Text[250])
        {
            Caption = 'Observation Notes';
            ToolTip = 'Specifies detailed notes about the behavioral observation.';
        }
        field(40; LunarPhase; Text[50])
        {
            Caption = 'Lunar Phase';
            ToolTip = 'Specifies the lunar phase at the time of observation.';
        }
        field(41; MoonName; Text[50])
        {
            Caption = 'Moon Name';
            ToolTip = 'Specifies the relevant moon name during observation.';
        }
        field(42; LunarTriggered; Boolean)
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

    trigger OnInsert()
    var
        IntEvents: Codeunit IntegrationEvents;
    begin
        IntEvents.OnAfterInsertBehavioralLog(Rec);
    end;
}
