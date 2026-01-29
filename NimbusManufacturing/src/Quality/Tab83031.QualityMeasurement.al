namespace Nubimancy.Manufacturing.Quality;

using Nubimancy.Manufacturing.Enums;

table 83031 "Quality Measurement"
{
    Caption = 'Quality Measurement';
    DataClassification = CustomerContent;
    LookupPageId = "Quality Dashboard";
    DrillDownPageId = "Quality Dashboard";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the quality measurement.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Production Order No."; Code[20])
        {
            Caption = 'Production Order No.';
            ToolTip = 'Specifies the production order number being measured.';
            DataClassification = CustomerContent;
        }
        field(3; "Checkpoint Code"; Code[20])
        {
            Caption = 'Checkpoint Code';
            ToolTip = 'Specifies the quality checkpoint being measured.';
            DataClassification = CustomerContent;
            TableRelation = "Quality Checkpoint".Code;
        }
        field(4; "Measurement Value"; Decimal)
        {
            Caption = 'Measurement Value';
            ToolTip = 'Specifies the measured value for this checkpoint.';
            DataClassification = CustomerContent;
        }
        field(5; "Quality Result"; Enum "Quality Result")
        {
            Caption = 'Quality Result';
            ToolTip = 'Specifies the result of the quality measurement.';
            DataClassification = CustomerContent;
        }
        field(6; "Measured Date"; Date)
        {
            Caption = 'Measured Date';
            ToolTip = 'Specifies the date when the measurement was taken.';
            DataClassification = CustomerContent;
        }
        field(7; "Measured By"; Code[50])
        {
            Caption = 'Measured By';
            ToolTip = 'Specifies who performed the measurement.';
            DataClassification = CustomerContent;
        }
        field(8; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about the measurement.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ProductionOrder; "Production Order No.", "Checkpoint Code")
        {
        }
    }
}
