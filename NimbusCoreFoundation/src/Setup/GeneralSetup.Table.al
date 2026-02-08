namespace Nubimancy.CoreFoundation.Setup;

table 80000 GeneralSetup
{
    Caption = 'Nubimancy General Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "General Setup";
    LookupPageId = "General Setup";

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; DefaultClimateZone; Enum "Climate Zone")
        {
            Caption = 'Default Climate Zone';
            ToolTip = 'Specifies the default climate zone used when no realm or city override exists.';
        }
        field(20; EnableLunarCycleAlerts; Boolean)
        {
            Caption = 'Enable Lunar Cycle Alerts';
            ToolTip = 'Specifies whether lunar cycle business impact alerts are generated automatically.';
        }
        field(30; EnableTradeCompliance; Boolean)
        {
            Caption = 'Enable Trade Compliance';
            ToolTip = 'Specifies whether real-time trade compliance validation is active on sales orders.';
        }
        field(40; CityCodeMandatory; Boolean)
        {
            Caption = 'City Code Mandatory';
            ToolTip = 'Specifies whether a City Code is required on Customer, Vendor, and Location records.';
        }
        field(50; DefaultGuildType; Enum "Guild Type")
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
