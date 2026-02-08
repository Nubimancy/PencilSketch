namespace Nubimancy.Manufacturing.Quality;

table 83030 QualityCheckpoint
{
    Caption = 'Quality Checkpoint';
    DataClassification = CustomerContent;
    LookupPageId = "Quality Checkpoint List";
    DrillDownPageId = "Quality Checkpoint List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the quality checkpoint.';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the quality checkpoint.';
            DataClassification = CustomerContent;
        }
        field(3; CheckType; Option)
        {
            Caption = 'Check Type';
            ToolTip = 'Specifies the type of quality check to be performed.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Visual,Measurement,Functional,Magical;
            OptionCaption = ' ,Visual,Measurement,Functional,Magical';
        }
        field(4; PassThreshold; Decimal)
        {
            Caption = 'Pass Threshold';
            ToolTip = 'Specifies the minimum threshold value for passing the quality check.';
            DataClassification = CustomerContent;
        }
        field(5; FailThreshold; Decimal)
        {
            Caption = 'Fail Threshold';
            ToolTip = 'Specifies the maximum threshold value before the quality check fails.';
            DataClassification = CustomerContent;
        }
        field(6; MeasurementUnit; Text[20])
        {
            Caption = 'Measurement Unit';
            ToolTip = 'Specifies the unit of measurement for the quality check.';
            DataClassification = CustomerContent;
        }
        field(7; Mandatory; Boolean)
        {
            Caption = 'Mandatory';
            ToolTip = 'Specifies whether this quality checkpoint is mandatory.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(8; SequenceOrder; Integer)
        {
            Caption = 'Sequence Order';
            ToolTip = 'Specifies the order in which this checkpoint should be performed.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(Sequence; "Sequence Order")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Check Type")
        {
        }
    }
}
