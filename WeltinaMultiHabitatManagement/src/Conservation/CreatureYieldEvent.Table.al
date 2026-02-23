namespace Nubimancy.MultiHabitat.Conservation;

/// <summary>
/// Records actual yield harvest instances against individual creatures, referencing
/// the SpeciesYieldProfile for baseline cadence and ethical limit expectations.
/// Enables tracking of actual yields against species profiles for sustainable harvest management.
/// </summary>
table 58014 CreatureYieldEvent
{
    Caption = 'Creature Yield Event';
    DataClassification = CustomerContent;
    DrillDownPageId = "Creature Yield Event List";
    LookupPageId = "Creature Yield Event List";

    fields
    {
        field(1; EventNo.; Code[20])
        {
            Caption = 'Event No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique event number for this yield harvest record.';
        }
        field(2; CreatureNo.; Code[20])
        {
            Caption = 'Creature No.';
            NotBlank = true;
            ToolTip = 'Specifies the individual creature from which the component was harvested.';
        }
        field(3; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            NotBlank = true;
            ToolTip = 'Specifies the species of the creature being harvested.';
        }
        field(4; ComponentType; Code[30])
        {
            Caption = 'Component Type';
            NotBlank = true;
            TableRelation = "Species Yield Profile".ComponentType where(SpeciesCode = field(SpeciesCode));
            ToolTip = 'Specifies the type of component harvested. Must match a profile in the Species Yield Profile table.';
        }
        field(10; YieldDate; Date)
        {
            Caption = 'Yield Date';
            NotBlank = true;
            ToolTip = 'Specifies the date on which the harvest event occurred.';
        }
        field(20; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the quantity of component harvested in this event.';
        }
        field(21; QualityGrade; Code[10])
        {
            Caption = 'Quality Grade';
            ToolTip = 'Specifies the quality grade of the harvested component (e.g., A, B, C or Superior, Standard, Substandard).';
        }
        field(30; HarvestedBy; Code[20])
        {
            Caption = 'Harvested By';
            ToolTip = 'Specifies the guild member code of the warden or specialist who performed the harvest.';
        }
        field(40; VetApprovalNo.; Code[20])
        {
            Caption = 'Vet Approval No.';
            ToolTip = 'Specifies the veterinary approval reference number, if required by the species yield profile.';
        }
        field(50; LinkedItemNo.; Code[20])
        {
            Caption = 'Linked Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the BC Item number this component yield is linked to for inventory purposes.';
        }
        field(51; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any notes about this harvest event, including creature welfare observations.';
        }
    }

    keys
    {
        key(PK; EventNo.)
        {
            Clustered = true;
        }
        key(CreatureKey; CreatureNo., YieldDate)
        {
        }
        key(SpeciesDateKey; SpeciesCode, ComponentType, YieldDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; EventNo., CreatureNo., ComponentType, YieldDate, Quantity)
        {
        }
        fieldgroup(Brick; EventNo., CreatureNo., SpeciesCode, ComponentType, YieldDate, Quantity, QualityGrade)
        {
        }
    }
}
