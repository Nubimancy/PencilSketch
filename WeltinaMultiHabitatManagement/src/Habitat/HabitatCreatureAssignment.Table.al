namespace Nubimancy.MultiHabitat.Habitat;

table 58002 "Habitat Creature Assignment"
{
    Caption = 'Habitat Creature Assignment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this assignment.';
        }
        field(2; "Habitat Code"; Code[20])
        {
            Caption = 'Habitat Code';
            TableRelation = "Habitat Profile".Code;
            ToolTip = 'Specifies the habitat this creature is assigned to.';
        }
        field(3; "Creature No."; Code[20])
        {
            Caption = 'Creature No.';
            NotBlank = true;
            ToolTip = 'Specifies the creature assigned to this habitat.';
        }
        field(4; "Creature Name"; Text[100])
        {
            Caption = 'Creature Name';
            ToolTip = 'Specifies the name of the assigned creature.';
        }
        field(10; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the assigned creature.';
        }
        field(11; "Species Name"; Text[100])
        {
            Caption = 'Species Name';
            ToolTip = 'Specifies the species name of the assigned creature.';
        }
        field(20; "Assignment Date"; Date)
        {
            Caption = 'Assignment Date';
            ToolTip = 'Specifies the date this creature was assigned to the habitat.';
        }
        field(21; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the date this assignment ended, if applicable.';
        }
        field(22; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this habitat assignment is currently active.';
        }
        field(30; "Space Required (Sq M)"; Decimal)
        {
            Caption = 'Space Required (Sq M)';
            DecimalPlaces = 0;
            MinValue = 0;
            ToolTip = 'Specifies the space required by this creature in square meters.';
        }
        field(40; "Compatibility Validated"; Boolean)
        {
            Caption = 'Compatibility Validated';
            Editable = false;
            ToolTip = 'Specifies whether species compatibility has been validated for this habitat.';
        }
        field(41; "Validation Notes"; Text[250])
        {
            Caption = 'Validation Notes';
            ToolTip = 'Specifies any notes from the compatibility validation process.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(HabitatKey; "Habitat Code", Active)
        {
        }
        key(CreatureKey; "Creature No.", Active)
        {
        }
    }

    trigger OnInsert()
    begin
        "Assignment Date" := Today();
    end;
}
