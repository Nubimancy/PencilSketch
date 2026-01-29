namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.AleQuality.BarrelTracking;

table 62012 "Preservation Measurement"
{
    Caption = 'Preservation Measurement';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this measurement.';
            AutoIncrement = true;
        }
        field(2; "Barrel No."; Code[20])
        {
            Caption = 'Barrel No.';
            DataClassification = CustomerContent;
            TableRelation = "Barrel Asset"."No.";
            ToolTip = 'Specifies the barrel that was measured.';
        }
        field(10; "Measurement Date"; Date)
        {
            Caption = 'Measurement Date';
            ToolTip = 'Specifies the date the measurement was taken.';
        }
        field(11; "Measurement Time"; Time)
        {
            Caption = 'Measurement Time';
            ToolTip = 'Specifies the time the measurement was taken.';
        }
        field(20; "Effectiveness %"; Decimal)
        {
            Caption = 'Effectiveness %';
            ToolTip = 'Specifies the measured preservation effectiveness percentage.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(21; "Preservation Level"; Enum "Preservation Level")
        {
            Caption = 'Preservation Level';
            ToolTip = 'Specifies the preservation level category for this measurement.';
        }
        field(30; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the location where the measurement was taken.';
        }
        field(31; "Climate Zone"; Text[30])
        {
            Caption = 'Climate Zone';
            ToolTip = 'Specifies the climate zone at the measurement location.';
        }
        field(32; "Temperature (C)"; Decimal)
        {
            Caption = 'Temperature (C)';
            ToolTip = 'Specifies the ambient temperature in Celsius at time of measurement.';
            DecimalPlaces = 1;
        }
        field(40; "Measured By"; Text[100])
        {
            Caption = 'Measured By';
            ToolTip = 'Specifies who performed the measurement (e.g., Caskwarden name).';
        }
        field(41; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any observations about the measurement.';
        }
        field(50; "Degradation Rate (% per Day)"; Decimal)
        {
            Caption = 'Degradation Rate (% per Day)';
            ToolTip = 'Specifies the calculated degradation rate at this measurement point.';
            DecimalPlaces = 3;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(BarrelDateKey; "Barrel No.", "Measurement Date", "Measurement Time")
        {
        }
        key(LocationKey; "Location Code", "Measurement Date")
        {
        }
    }
}
