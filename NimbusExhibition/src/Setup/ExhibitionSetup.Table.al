namespace Nubimancy.Exhibition.Setup;

using Nubimancy.Exhibition;

table 82000 ExhibitionSetup
{
    Caption = 'Exhibition Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            ToolTip = 'Specifies the primary key for the exhibition setup record.';
            DataClassification = CustomerContent;
        }
        field(10; DefaultEventLocationCode; Code[20])
        {
            Caption = 'Default Event Location Code';
            ToolTip = 'Specifies the default location code for events.';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(11; EventNos.; Code[20])
        {
            Caption = 'Event Nos.';
            ToolTip = 'Specifies the number series for events.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(12; RegistrationNos.; Code[20])
        {
            Caption = 'Registration Nos.';
            ToolTip = 'Specifies the number series for registrations.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(13; FacilityNos.; Code[20])
        {
            Caption = 'Facility Nos.';
            ToolTip = 'Specifies the number series for facilities.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(20; EnableWaitlistManagement; Boolean)
        {
            Caption = 'Enable Waitlist Management';
            ToolTip = 'Specifies whether waitlist management is enabled for registrations.';
            DataClassification = CustomerContent;
        }
        field(21; Auto-ConfirmRegistrations; Boolean)
        {
            Caption = 'Auto-Confirm Registrations';
            ToolTip = 'Specifies whether registrations are automatically confirmed.';
            DataClassification = CustomerContent;
        }
        field(22; DefaultRegistrationFee; Decimal)
        {
            Caption = 'Default Registration Fee';
            ToolTip = 'Specifies the default fee for event registrations.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(30; FacilityBookingLeadTime; Integer)
        {
            Caption = 'Facility Booking Lead Time';
            ToolTip = 'Specifies the minimum number of days required to book a facility in advance.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(31; MaxEventDurationDays; Integer)
        {
            Caption = 'Max Event Duration Days';
            ToolTip = 'Specifies the maximum duration in days for a single event.';
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(40; DefaultPatronClassification; Text[50])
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

    trigger OnBeforeModify()
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeModifyExhibitionSetup(Rec, IsHandled);
        if IsHandled then
            Error('');
    end;

    trigger OnAfterModify()
    var
        IntEvents: Codeunit IntegrationEvents;
    begin
        IntEvents.OnAfterModifyExhibitionSetup(Rec);
    end;
}
