namespace Nubimancy.Exhibition.Setup;

table 82000 ExhibitionSetup
{
    Caption = 'Exhibition Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            ToolTip = 'Specifies the primary key for the exhibition setup record.';
            DataClassification = CustomerContent;
        }
        field(10; "Default Event Location Code"; Code[20])
        {
            Caption = 'Default Event Location Code';
            ToolTip = 'Specifies the default location code for events.';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(11; "Event Nos."; Code[20])
        {
            Caption = 'Event Nos.';
            ToolTip = 'Specifies the number series for events.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(12; "Registration Nos."; Code[20])
        {
            Caption = 'Registration Nos.';
            ToolTip = 'Specifies the number series for registrations.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(13; "Facility Nos."; Code[20])
        {
            Caption = 'Facility Nos.';
            ToolTip = 'Specifies the number series for facilities.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(20; "Enable Waitlist Management"; Boolean)
        {
            Caption = 'Enable Waitlist Management';
            ToolTip = 'Specifies whether waitlist management is enabled for registrations.';
            DataClassification = CustomerContent;
        }
        field(21; "Auto-Confirm Registrations"; Boolean)
        {
            Caption = 'Auto-Confirm Registrations';
            ToolTip = 'Specifies whether registrations are automatically confirmed.';
            DataClassification = CustomerContent;
        }
        field(22; "Default Registration Fee"; Decimal)
        {
            Caption = 'Default Registration Fee';
            ToolTip = 'Specifies the default fee for event registrations.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(30; "Facility Booking Lead Time"; Integer)
        {
            Caption = 'Facility Booking Lead Time';
            ToolTip = 'Specifies the minimum number of days required to book a facility in advance.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(31; "Max Event Duration Days"; Integer)
        {
            Caption = 'Max Event Duration Days';
            ToolTip = 'Specifies the maximum duration in days for a single event.';
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(40; "Default Patron Classification"; Text[50])
        {
            Caption = 'Default Patron Classification';
            ToolTip = 'Specifies the default classification for new patrons.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
