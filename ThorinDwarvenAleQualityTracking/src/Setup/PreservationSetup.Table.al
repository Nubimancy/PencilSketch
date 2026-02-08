namespace Nubimancy.AleQuality.Setup;

table 62099 "Preservation Setup"
{
    Caption = 'Preservation Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "Preservation Setup";
    LookupPageId = "Preservation Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; "Full Threshold %"; Decimal)
        {
            Caption = 'Full Threshold %';
            ToolTip = 'Specifies the minimum preservation percentage for Full preservation level.';
            InitValue = 95;
            MinValue = 0;
            MaxValue = 100;
        }
        field(20; "Good Threshold %"; Decimal)
        {
            Caption = 'Good Threshold %';
            ToolTip = 'Specifies the minimum preservation percentage for Good preservation level.';
            InitValue = 80;
            MinValue = 0;
            MaxValue = 100;
        }
        field(30; "Adequate Threshold %"; Decimal)
        {
            Caption = 'Adequate Threshold %';
            ToolTip = 'Specifies the minimum preservation percentage for Adequate preservation level.';
            InitValue = 65;
            MinValue = 0;
            MaxValue = 100;
        }
        field(40; "Low Threshold %"; Decimal)
        {
            Caption = 'Low Threshold %';
            ToolTip = 'Specifies the minimum preservation percentage for Low preservation level.';
            InitValue = 50;
            MinValue = 0;
            MaxValue = 100;
        }
        field(50; "Alert Threshold %"; Decimal)
        {
            Caption = 'Alert Threshold %';
            ToolTip = 'Specifies the preservation percentage below which alerts are triggered.';
            InitValue = 65;
            MinValue = 0;
            MaxValue = 100;
        }
        field(60; "Default Degradation Rate"; Decimal)
        {
            Caption = 'Default Degradation Rate';
            ToolTip = 'Specifies the default degradation rate per day when insufficient measurement data exists.';
            InitValue = 0.5;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(100; "Herbal Degradation Factor"; Decimal)
        {
            Caption = 'Herbal Degradation Factor';
            ToolTip = 'Specifies the degradation factor for Herbal ale category.';
            InitValue = 1.3;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(110; "Fire Brewed Degradation Factor"; Decimal)
        {
            Caption = 'Fire Brewed Degradation Factor';
            ToolTip = 'Specifies the degradation factor for Fire Brewed ale category.';
            InitValue = 0.8;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(120; "Ice Ale Degradation Factor"; Decimal)
        {
            Caption = 'Ice Ale Degradation Factor';
            ToolTip = 'Specifies the degradation factor for Ice Ale category.';
            InitValue = 1.1;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(130; "Alchemical Degradation Factor"; Decimal)
        {
            Caption = 'Alchemical Degradation Factor';
            ToolTip = 'Specifies the degradation factor for Alchemical ale category.';
            InitValue = 1.5;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(140; "Traditional Degradation Factor"; Decimal)
        {
            Caption = 'Traditional Degradation Factor';
            ToolTip = 'Specifies the degradation factor for Traditional ale category.';
            InitValue = 1.0;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(150; "Seasonal Degradation Factor"; Decimal)
        {
            Caption = 'Seasonal Degradation Factor';
            ToolTip = 'Specifies the degradation factor for Seasonal ale category.';
            InitValue = 1.2;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(160; "Limited Edition Degradation Factor"; Decimal)
        {
            Caption = 'Limited Edition Degradation Factor';
            ToolTip = 'Specifies the degradation factor for Limited Edition ale category.';
            InitValue = 1.2;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(200; "Critical Threshold %"; Decimal)
        {
            Caption = 'Critical Threshold %';
            ToolTip = 'Specifies the preservation percentage at which a barrel is considered critical and requires re-enchantment.';
            InitValue = 50;
            MinValue = 0;
            MaxValue = 100;
        }
        field(210; "Reenchantment Lead Time Days"; Integer)
        {
            Caption = 'Reenchantment Lead Time Days';
            ToolTip = 'Specifies the number of days lead time needed to arrange re-enchantment with Delyra.';
            InitValue = 30;
            MinValue = 0;
        }
        field(220; "Reenchantment Buffer Days"; Integer)
        {
            Caption = 'Reenchantment Buffer Days';
            ToolTip = 'Specifies the buffer days before critical threshold to schedule re-enchantment.';
            InitValue = 5;
            MinValue = 0;
        }
        field(230; "Max Reenchantment Count"; Integer)
        {
            Caption = 'Max Reenchantment Count';
            ToolTip = 'Specifies the maximum number of re-enchantments before retirement is recommended.';
            InitValue = 10;
            MinValue = 0;
        }
        field(240; "Max Barrel Age Days"; Integer)
        {
            Caption = 'Max Barrel Age Days';
            ToolTip = 'Specifies the maximum barrel age in days before retirement is recommended.';
            InitValue = 1800;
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
