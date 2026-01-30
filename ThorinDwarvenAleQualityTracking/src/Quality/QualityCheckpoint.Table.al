namespace Nubimancy.AleQuality.Quality;

table 62015 "Quality Checkpoint"
{
    Caption = 'Quality Checkpoint';
    DataClassification = CustomerContent;
    DrillDownPageId = "Quality Checkpoint List";
    LookupPageId = "Quality Checkpoint List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this quality checkpoint.';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of this quality checkpoint.';
        }
        field(10; "Checkpoint Type"; Text[30])
        {
            Caption = 'Checkpoint Type';
            ToolTip = 'Specifies the type of checkpoint (e.g., Brewery Seal, Hub Receipt, Pre-Delivery, Tavern Delivery).';
        }
        field(11; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            ToolTip = 'Specifies the order of this checkpoint in the distribution chain.';
            MinValue = 0;
        }
        field(20; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the location associated with this checkpoint.';
        }
        field(30; "Requires Taste Profile"; Boolean)
        {
            Caption = 'Requires Taste Profile';
            ToolTip = 'Specifies whether taste profile measurement is required at this checkpoint.';
        }
        field(31; "Requires Purity Score"; Boolean)
        {
            Caption = 'Requires Purity Score';
            ToolTip = 'Specifies whether purity score measurement is required at this checkpoint.';
        }
        field(32; "Requires Potency Rating"; Boolean)
        {
            Caption = 'Requires Potency Rating';
            ToolTip = 'Specifies whether potency rating is required at this checkpoint.';
        }
        field(33; "Requires Preservation Check"; Boolean)
        {
            Caption = 'Requires Preservation Check';
            ToolTip = 'Specifies whether preservation status verification is required at this checkpoint.';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(SequenceKey; "Sequence No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Checkpoint Type")
        {
        }
    }
}
