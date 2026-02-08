namespace Nubimancy.Tournament.Setup;

table 53099 "Tournament Setup"
{
    Caption = 'Tournament Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "Tournament Setup";
    LookupPageId = "Tournament Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; "Peak Qualification Threshold"; Decimal)
        {
            Caption = 'Peak Qualification Threshold';
            ToolTip = 'Specifies the minimum qualification points required for automatic Peak Tournament qualification.';
            InitValue = 400;
            MinValue = 0;
        }
        field(20; "Peak Bracket Capacity"; Integer)
        {
            Caption = 'Peak Bracket Capacity';
            ToolTip = 'Specifies the maximum number of fighters in the Peak Tournament bracket.';
            InitValue = 16;
            MinValue = 2;
        }
        field(30; "Win Base Points"; Decimal)
        {
            Caption = 'Win Base Points';
            ToolTip = 'Specifies the base qualification points awarded for a match win before arena weighting.';
            InitValue = 15;
            MinValue = 0;
        }
        field(40; "Loss Base Points"; Decimal)
        {
            Caption = 'Loss Base Points';
            ToolTip = 'Specifies the base qualification points awarded for a match loss before arena weighting.';
            InitValue = 5;
            MinValue = 0;
        }
        field(50; "Draw Base Points"; Decimal)
        {
            Caption = 'Draw Base Points';
            ToolTip = 'Specifies the base qualification points awarded for a match draw before arena weighting.';
            InitValue = 8;
            MinValue = 0;
        }
        field(100; "Volcanic Arena Weighting"; Decimal)
        {
            Caption = 'Volcanic Arena Weighting';
            ToolTip = 'Specifies the difficulty weighting multiplier for Volcanic arena matches.';
            InitValue = 1.5;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(110; "Sea Arena Weighting"; Decimal)
        {
            Caption = 'Sea Arena Weighting';
            ToolTip = 'Specifies the difficulty weighting multiplier for Sea arena matches.';
            InitValue = 1.3;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(120; "Desert Arena Weighting"; Decimal)
        {
            Caption = 'Desert Arena Weighting';
            ToolTip = 'Specifies the difficulty weighting multiplier for Desert arena matches.';
            InitValue = 1.2;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(130; "Underground Arena Weighting"; Decimal)
        {
            Caption = 'Underground Arena Weighting';
            ToolTip = 'Specifies the difficulty weighting multiplier for Underground arena matches.';
            InitValue = 1.1;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(140; "Mountain Arena Weighting"; Decimal)
        {
            Caption = 'Mountain Arena Weighting';
            ToolTip = 'Specifies the difficulty weighting multiplier for Mountain arena matches.';
            InitValue = 1.0;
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
