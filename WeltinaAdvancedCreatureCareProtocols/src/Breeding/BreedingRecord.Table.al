namespace Nubimancy.CreatureCare.Breeding;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56007 BreedingRecord
{
    Caption = 'Breeding Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this breeding record.';
            AutoIncrement = true;
        }
        field(2; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species involved in this breeding event.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(10; ParentAResourceNo.; Code[20])
        {
            Caption = 'Parent A Resource No.';
            ToolTip = 'Specifies the first parent creature resource number.';
            TableRelation = Resource."No.";
        }
        field(11; ParentBResourceNo.; Code[20])
        {
            Caption = 'Parent B Resource No.';
            ToolTip = 'Specifies the second parent creature resource number.';
            TableRelation = Resource."No.";
        }
        field(20; MatingDate; Date)
        {
            Caption = 'Mating Date';
            ToolTip = 'Specifies the date of the mating event.';
        }
        field(21; ExpectedHatchDate; Date)
        {
            Caption = 'Expected Hatch Date';
            ToolTip = 'Specifies the expected hatch or birth date based on species gestation period.';
        }
        field(22; ActualHatchDate; Date)
        {
            Caption = 'Actual Hatch Date';
            ToolTip = 'Specifies the actual hatch or birth date.';
        }
        field(30; GeneticDiversityScore; Decimal)
        {
            Caption = 'Genetic Diversity Score';
            ToolTip = 'Specifies the calculated genetic diversity score for this pairing.';
        }
        field(31; BreedingStatus; Text[50])
        {
            Caption = 'Breeding Status';
            ToolTip = 'Specifies the current status (planned, mated, gestating, hatched, failed).';
        }
        field(32; OffspringCount; Integer)
        {
            Caption = 'Offspring Count';
            ToolTip = 'Specifies the number of offspring produced.';
        }
        field(33; OffspringResourceNo.; Code[20])
        {
            Caption = 'Offspring Resource No.';
            ToolTip = 'Specifies the resource number of the offspring (if single).';
            TableRelation = Resource."No.";
        }
        field(40; MedicalClearanceA; Boolean)
        {
            Caption = 'Medical Clearance A';
            ToolTip = 'Specifies whether Parent A has medical clearance for breeding.';
        }
        field(41; MedicalClearanceB; Boolean)
        {
            Caption = 'Medical Clearance B';
            ToolTip = 'Specifies whether Parent B has medical clearance for breeding.';
        }
        field(50; "Notes"; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this breeding event.';
        }
        field(51; "Complications"; Text[250])
        {
            Caption = 'Complications';
            ToolTip = 'Specifies any complications that occurred during breeding or gestation.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(SpeciesIdx; "Species Code", "Mating Date")
        {
        }
        key(ParentAIdx; "Parent A Resource No.")
        {
        }
        key(ParentBIdx; "Parent B Resource No.")
        {
        }
    }
}
