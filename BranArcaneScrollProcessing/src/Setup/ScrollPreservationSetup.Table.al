namespace Nubimancy.ArcaneScroll.Setup;

table 51099 "Scroll Preservation Setup"
{
    Caption = 'Scroll Preservation Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "Scroll Preservation Setup";
    LookupPageId = "Scroll Preservation Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; "Climate Lookahead Days"; Integer)
        {
            Caption = 'Climate Lookahead Days';
            ToolTip = 'Specifies the number of days in the future to check for climate-related preservation needs.';
            InitValue = 30;
            MinValue = 1;
        }
        field(20; "Full Threshold %"; Decimal)
        {
            Caption = 'Full Threshold %';
            ToolTip = 'Specifies the minimum preservation percentage for Full preservation status.';
            InitValue = 95;
            MinValue = 0;
            MaxValue = 100;
        }
        field(30; "Good Threshold %"; Decimal)
        {
            Caption = 'Good Threshold %';
            ToolTip = 'Specifies the minimum preservation percentage for Good preservation status.';
            InitValue = 90;
            MinValue = 0;
            MaxValue = 100;
        }
        field(40; "Degraded Threshold %"; Decimal)
        {
            Caption = 'Degraded Threshold %';
            ToolTip = 'Specifies the minimum preservation percentage for Degraded preservation status.';
            InitValue = 50;
            MinValue = 0;
            MaxValue = 100;
        }
        field(50; "Alert Threshold %"; Decimal)
        {
            Caption = 'Alert Threshold %';
            ToolTip = 'Specifies the preservation percentage below which alerts are triggered.';
            InitValue = 90;
            MinValue = 0;
            MaxValue = 100;
        }
        field(60; "Default Temperature Min"; Decimal)
        {
            Caption = 'Default Temperature Min';
            ToolTip = 'Specifies the default minimum temperature tolerance for scroll preservation.';
            InitValue = 15;
            DecimalPlaces = 1 : 1;
        }
        field(70; "Default Temperature Max"; Decimal)
        {
            Caption = 'Default Temperature Max';
            ToolTip = 'Specifies the default maximum temperature tolerance for scroll preservation.';
            InitValue = 25;
            DecimalPlaces = 1 : 1;
        }
        field(80; "Default Humidity Min %"; Decimal)
        {
            Caption = 'Default Humidity Min %';
            ToolTip = 'Specifies the default minimum humidity tolerance for scroll preservation.';
            InitValue = 30;
            MinValue = 0;
            MaxValue = 100;
        }
        field(90; "Default Humidity Max %"; Decimal)
        {
            Caption = 'Default Humidity Max %';
            ToolTip = 'Specifies the default maximum humidity tolerance for scroll preservation.';
            InitValue = 60;
            MinValue = 0;
            MaxValue = 100;
        }
        field(100; "Default Degradation Rate"; Decimal)
        {
            Caption = 'Default Degradation Rate';
            ToolTip = 'Specifies the default degradation rate per month when insufficient requirement data exists.';
            InitValue = 2;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }

    var
        RecordHasBeenRead: Boolean;

    procedure GetRecordOnce()
    begin
        if RecordHasBeenRead then
            exit;
        if not Get() then begin
            Init();
            Insert(true);
        end;
        RecordHasBeenRead := true;
    end;
}
