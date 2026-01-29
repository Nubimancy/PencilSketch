namespace Nubimancy.CoreFoundation.Lunar;

table 80040 "Lunar Cycle"
{
    Caption = 'Lunar Cycle';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; "Moon Type"; Enum "Moon Type")
        {
            Caption = 'Moon Type';
            ToolTip = 'Specifies which moon this cycle record tracks (Silvara or Coprus).';
        }
        field(20; "Cycle Start Date"; Date)
        {
            Caption = 'Cycle Start Date';
            ToolTip = 'Specifies the start date of this lunar cycle (new moon).';
        }
        field(21; "Cycle End Date"; Date)
        {
            Caption = 'Cycle End Date';
            ToolTip = 'Specifies the end date of this lunar cycle.';
        }
        field(30; "Cycle Length (Days)"; Integer)
        {
            Caption = 'Cycle Length (Days)';
            ToolTip = 'Specifies the length of the cycle in days (Silvara=28, Coprus=20).';
        }
        field(40; "Full Moon Date"; Date)
        {
            Caption = 'Full Moon Date';
            ToolTip = 'Specifies the date of the full moon within this cycle.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(MoonDateKey; "Moon Type", "Cycle Start Date")
        {
        }
    }
}
