namespace Nubimancy.MultiPlanar.Foundation;

table 59001 "Temporal Anchor Status"
{
    Caption = 'Temporal Anchor Status';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Dimensional Work Center"; Code[20])
        {
            Caption = 'Dimensional Work Center';
            ToolTip = 'Specifies the dimensional work center for this anchor status record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(3; "Check Date"; Date)
        {
            Caption = 'Check Date';
            ToolTip = 'Specifies the date the anchor status was checked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Check Time"; Time)
        {
            Caption = 'Check Time';
            ToolTip = 'Specifies the time the anchor status was checked.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Anchor Stable"; Boolean)
        {
            Caption = 'Anchor Stable';
            ToolTip = 'Specifies whether the temporal anchor is stable.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Drift Detected"; Boolean)
        {
            Caption = 'Drift Detected';
            ToolTip = 'Specifies whether temporal drift was detected during the check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Drift Magnitude"; Decimal)
        {
            Caption = 'Drift Magnitude';
            ToolTip = 'Specifies the magnitude of temporal drift detected (0 = none).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
        }
        field(13; "Status After Check"; Enum "Dimensional Status")
        {
            Caption = 'Status After Check';
            ToolTip = 'Specifies the dimensional status assigned after this check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Checked By"; Code[50])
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
        field(22; "Recalibration Required"; Boolean)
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
