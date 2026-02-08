namespace Nubimancy.CoreFoundation.Lunar;

table 80040 LunarCycle
{
    Caption = 'Lunar Cycle';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; MoonType; Enum "Moon Type")
        {
            Caption = 'Moon Type';
            ToolTip = 'Specifies which moon this cycle record tracks (Silvara or Coprus).';
        }
        field(20; CycleStartDate; Date)
        {
            Caption = 'Cycle Start Date';
            ToolTip = 'Specifies the start date of this lunar cycle (new moon).';
        }
        field(21; CycleEndDate; Date)
        {
            Caption = 'Cycle End Date';
            ToolTip = 'Specifies the end date of this lunar cycle.';
        }
        field(30; CycleLength(Days); Integer)
        {
            Caption = 'Cycle Length (Days)';
            ToolTip = 'Specifies the length of the cycle in days (Silvara=28, Coprus=20).';
        }
        field(40; FullMoonDate; Date)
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
