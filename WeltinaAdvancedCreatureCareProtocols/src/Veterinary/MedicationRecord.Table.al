namespace Nubimancy.CreatureCare.Veterinary;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56006 "Medication Record"
{
    Caption = 'Medication Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this medication record.';
            AutoIncrement = true;
        }
        field(2; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource number of the creature.';
            TableRelation = Resource."No.";
        }
        field(3; "Veterinary Record No."; Integer)
        {
            Caption = 'Veterinary Record No.';
            ToolTip = 'Specifies the related veterinary record entry number.';
            TableRelation = "Veterinary Record"."Entry No.";
        }
        field(10; "Medication Name"; Text[100])
        {
            Caption = 'Medication Name';
            ToolTip = 'Specifies the name of the medication administered.';
        }
        field(11; "Dosage"; Text[100])
        {
            Caption = 'Dosage';
            ToolTip = 'Specifies the dosage of the medication.';
        }
        field(12; "Frequency"; Text[50])
        {
            Caption = 'Frequency';
            ToolTip = 'Specifies how often the medication should be administered.';
        }
        field(13; "Route"; Text[50])
        {
            Caption = 'Route';
            ToolTip = 'Specifies the administration route (oral, injection, topical, etc.).';
        }
        field(20; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the date medication administration begins.';
        }
        field(21; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the date medication administration ends.';
        }
        field(22; "Active"; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this medication is currently being administered.';
        }
        field(30; "Side Effects Observed"; Text[250])
        {
            Caption = 'Side Effects Observed';
            ToolTip = 'Specifies any observed side effects from the medication.';
        }
        field(31; "Effectiveness Notes"; Text[250])
        {
            Caption = 'Effectiveness Notes';
            ToolTip = 'Specifies notes on how effective the medication has been.';
        }
        field(40; "Prescribing Veterinarian"; Text[100])
        {
            Caption = 'Prescribing Veterinarian';
            ToolTip = 'Specifies the veterinarian who prescribed this medication.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ResourceIdx; "Resource No.", "Active")
        {
        }
        key(VetRecordIdx; "Veterinary Record No.")
        {
        }
    }
}
