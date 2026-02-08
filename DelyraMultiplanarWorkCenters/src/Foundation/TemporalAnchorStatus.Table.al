namespace Nubimancy.MultiPlanar.Foundation;

table 59001 TemporalAnchorStatus
{
    Caption = 'Temporal Anchor Status';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; DimensionalWorkCenter; Code[20])
        {
            Caption = 'Dimensional Work Center';
            ToolTip = 'Specifies the dimensional work center for this anchor status record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(3; CheckDate; Date)
        {
            Caption = 'Check Date';
            ToolTip = 'Specifies the date the anchor status was checked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; CheckTime; Time)
        {
            Caption = 'Check Time';
            ToolTip = 'Specifies the time the anchor status was checked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; AnchorStable; Boolean)
        {
            Caption = 'Anchor Stable';
            ToolTip = 'Specifies whether the temporal anchor is stable.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; DriftDetected; Boolean)
        {
            Caption = 'Drift Detected';
            ToolTip = 'Specifies whether temporal drift was detected during the check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; DriftMagnitude; Decimal)
        {
            Caption = 'Drift Magnitude';
            ToolTip = 'Specifies the magnitude of temporal drift detected (0 = none).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
        }
        field(13; StatusAfterCheck; Enum "Dimensional Status")
        {
            Caption = 'Status After Check';
            ToolTip = 'Specifies the dimensional status assigned after this check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; CheckedBy; Code[50])
        {
            Caption = 'Checked By';
            ToolTip = 'Specifies who performed the anchor check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Notes"; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies notes about the anchor check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; RecalibrationRequired; Boolean)
        {
            Caption = 'Recalibration Required';
            ToolTip = 'Specifies whether recalibration is required after this check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(WorkCenter; "Dimensional Work Center", "Check Date")
        {
        }
    }
}
