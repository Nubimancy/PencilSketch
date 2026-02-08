namespace Nubimancy.CommunityEvent.Setup;

table 64099 "Event Orchestration Setup"
{
    Caption = 'Event Orchestration Setup';
    DataClassification = CustomerContent;
    DrillDownPageId = "Event Orchestration Setup";
    LookupPageId = "Event Orchestration Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = SystemMetadata;
        }
        field(10; "Tournament Staging Days"; Integer)
        {
            Caption = 'Tournament Staging Days';
            ToolTip = 'Specifies the number of days before a tournament event to stage supplies.';
            InitValue = 3;
            MinValue = 0;
        }
        field(20; "Festival Staging Days"; Integer)
        {
            Caption = 'Festival Staging Days';
            ToolTip = 'Specifies the number of days before a festival event to stage supplies.';
            InitValue = 7;
            MinValue = 0;
        }
        field(30; "Diplomatic Staging Days"; Integer)
        {
            Caption = 'Diplomatic Staging Days';
            ToolTip = 'Specifies the number of days before a diplomatic event to stage supplies.';
            InitValue = 5;
            MinValue = 0;
        }
        field(40; "Default Staging Days"; Integer)
        {
            Caption = 'Default Staging Days';
            ToolTip = 'Specifies the default number of days before an event to stage supplies.';
            InitValue = 3;
            MinValue = 0;
        }
        field(100; "Transport Cost per Barrel"; Decimal)
        {
            Caption = 'Transport Cost per Barrel';
            ToolTip = 'Specifies the estimated transport cost per barrel for event deliveries.';
            InitValue = 10;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(110; "Breakage Cost per Barrel"; Decimal)
        {
            Caption = 'Breakage Cost per Barrel';
            ToolTip = 'Specifies the estimated cost per broken barrel.';
            InitValue = 50;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(120; "Staging Cost per Day"; Decimal)
        {
            Caption = 'Staging Cost per Day';
            ToolTip = 'Specifies the estimated cost per day for staging barrels.';
            InitValue = 20;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(130; "Default Unit Price"; Decimal)
        {
            Caption = 'Default Unit Price';
            ToolTip = 'Specifies the default unit price for event supply deliveries.';
            InitValue = 100;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(200; "Convoy Proposal Lead Days"; Integer)
        {
            Caption = 'Convoy Proposal Lead Days';
            ToolTip = 'Specifies the number of days in advance to propose a new convoy.';
            InitValue = 7;
            MinValue = 0;
        }
        field(210; "Security Split %"; Decimal)
        {
            Caption = 'Security Split %';
            ToolTip = 'Specifies the percentage split for security costs (typically 50% for equal split).';
            InitValue = 50;
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            MaxValue = 100;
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
