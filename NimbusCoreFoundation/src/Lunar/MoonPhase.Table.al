namespace Nubimancy.CoreFoundation.Lunar;

table 80041 "Moon Phase"
{
    Caption = 'Moon Phase';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(2; "Moon Type"; Enum "Moon Type")
        {
            Caption = 'Moon Type';
            ToolTip = 'Specifies which moon (Silvara or Coprus).';
        }
        field(10; "Cycle Phase"; Enum "Cycle Phase")
        {
            Caption = 'Cycle Phase';
            ToolTip = 'Specifies the current phase of the moon on this date.';
        }
        field(20; "Illumination Pct"; Decimal)
        {
            Caption = 'Illumination %';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
            ToolTip = 'Specifies the percentage of the moon that is illuminated.';
        }
        field(30; "Days Into Cycle"; Integer)
        {
            Caption = 'Days Into Cycle';
            ToolTip = 'Specifies the number of days since the start of the current cycle.';
        }
    }

    keys
    {
        key(PK; "Date", "Moon Type")
        {
            Clustered = true;
        }
    }
}
