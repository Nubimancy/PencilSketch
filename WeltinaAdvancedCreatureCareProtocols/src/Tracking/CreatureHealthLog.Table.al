namespace Nubimancy.CreatureCare.Tracking;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56003 CreatureHealthLog
{
    Caption = 'Creature Health Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this health log record.';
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
            ToolTip = 'Specifies the date of the health observation.';
        }
        field(11; ObservationTime; Time)
        {
            Caption = 'Observation Time';
            ToolTip = 'Specifies the time of the health observation.';
        }
        field(12; HealthStatus; Enum "Health Status")
        {
            Caption = 'Health Status';
            ToolTip = 'Specifies the health status observed.';
        }
        field(20; ObservationNotes; Text[250])
        {
            Caption = 'Observation Notes';
            ToolTip = 'Specifies detailed notes about the health observation.';
        }
        field(21; Temperature(C); Decimal)
        {
            Caption = 'Temperature (C)';
            ToolTip = 'Specifies the measured body temperature in Celsius.';
        }
        field(22; Weight(kg); Decimal)
        {
            Caption = 'Weight (kg)';
            ToolTip = 'Specifies the measured weight in kilograms.';
        }
        field(23; HeartRate; Integer)
        {
            Caption = 'Heart Rate';
            ToolTip = 'Specifies the measured heart rate.';
        }
        field(30; ConditionObserved; Text[100])
        {
            Caption = 'Condition Observed';
            ToolTip = 'Specifies any specific condition observed during this check.';
        }
        field(31; IsChronic; Boolean)
        {
            Caption = 'Is Chronic';
            ToolTip = 'Specifies whether the observed condition is chronic.';
        }
        field(32; InjuryReported; Boolean)
        {
            Caption = 'Injury Reported';
            ToolTip = 'Specifies whether an injury was reported.';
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
        key(SpeciesIdx; "Species Code", "Observation Date")
        {
        }
    }

    trigger OnInsert()
    var
        IntEvents: Codeunit IntegrationEvents;
    begin
        IntEvents.OnAfterInsertHealthLog(Rec);
    end;
}
