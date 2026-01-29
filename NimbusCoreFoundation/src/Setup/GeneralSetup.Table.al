namespace Nubimancy.CoreFoundation.Setup;

table 80000 "General Setup"
{
    Caption = 'Nubimancy General Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "General Setup";
    LookupPageId = "General Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; "Default Climate Zone"; Enum "Climate Zone")
        {
            Caption = 'Default Climate Zone';
            ToolTip = 'Specifies the default climate zone used when no realm or city override exists.';
        }
        field(20; "Enable Lunar Cycle Alerts"; Boolean)
        {
            Caption = 'Enable Lunar Cycle Alerts';
            ToolTip = 'Specifies whether lunar cycle business impact alerts are generated automatically.';
        }
        field(30; "Enable Trade Compliance"; Boolean)
        {
            Caption = 'Enable Trade Compliance';
            ToolTip = 'Specifies whether real-time trade compliance validation is active on sales orders.';
        }
        field(40; "City Code Mandatory"; Boolean)
        {
            Caption = 'City Code Mandatory';
            ToolTip = 'Specifies whether a City Code is required on Customer, Vendor, and Location records.';
        }
        field(50; "Default Guild Type"; Enum "Guild Type")
        {
            Caption = 'Default Guild Type';
            ToolTip = 'Specifies the default guild type assigned to new guilds.';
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
        Get();
        RecordHasBeenRead := true;
    end;
}
