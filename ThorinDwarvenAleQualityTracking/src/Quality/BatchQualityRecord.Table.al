namespace Nubimancy.AleQuality.Quality;

using Nubimancy.AleQuality.Preservation;

table 62016 "Batch Quality Record"
{
    Caption = 'Batch Quality Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this quality record.';
            AutoIncrement = true;
        }
        field(2; "Batch No."; Code[20])
        {
            Caption = 'Batch No.';
            ToolTip = 'Specifies the batch number being measured.';
        }
        field(3; "Checkpoint Code"; Code[20])
        {
            Caption = 'Checkpoint Code';
            DataClassification = CustomerContent;
            TableRelation = "Quality Checkpoint".Code;
            ToolTip = 'Specifies the quality checkpoint where this measurement was taken.';
        }
        field(10; "Measurement Date"; Date)
        {
            Caption = 'Measurement Date';
            ToolTip = 'Specifies the date the quality measurement was taken.';
        }
        field(11; "Measurement Time"; Time)
        {
            Caption = 'Measurement Time';
            ToolTip = 'Specifies the time the measurement was taken.';
        }
        field(20; "Taste Profile"; Text[100])
        {
            Caption = 'Taste Profile';
            ToolTip = 'Specifies the taste profile assessment at this checkpoint.';
        }
        field(21; "Purity Score"; Decimal)
        {
            Caption = 'Purity Score';
            ToolTip = 'Specifies the purity score percentage (0-100).';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(22; "Potency Rating"; Decimal)
        {
            Caption = 'Potency Rating';
            ToolTip = 'Specifies the potency rating percentage (0-100).';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(23; "Preservation Status %"; Decimal)
        {
            Caption = 'Preservation Status %';
            ToolTip = 'Specifies the preservation effectiveness at time of measurement.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(24; "Preservation Level"; Enum "Preservation Level")
        {
            Caption = 'Preservation Level';
            ToolTip = 'Specifies the preservation level at this checkpoint.';
        }
        field(30; "Quality Grade"; Enum "Quality Grade")
        {
            Caption = 'Quality Grade';
            ToolTip = 'Specifies the overall quality grade assigned at this checkpoint.';
        }
        field(40; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
            ToolTip = 'Specifies the item (ale) being measured.';
        }
        field(41; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the brewery vendor that produced this batch.';
        }
        field(42; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the location where the measurement was taken.';
        }
        field(50; "Measured By"; Text[100])
        {
            Caption = 'Measured By';
            ToolTip = 'Specifies who performed the quality measurement.';
        }
        field(51; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this quality measurement.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(BatchKey; "Batch No.", "Checkpoint Code")
        {
        }
        key(ItemKey; "Item No.", "Batch No.")
        {
        }
        key(VendorKey; "Vendor No.", "Measurement Date")
        {
        }
    }
}
