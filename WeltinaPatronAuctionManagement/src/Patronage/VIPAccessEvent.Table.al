namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Records an exclusive experience event offered to qualifying VIP patrons.
/// Examples include private preserve tours, research briefings delivered by conservation
/// scientists, and enclosure naming ceremonies for Founding-level sponsors.
///
/// The MinAccessTier field enforces which patrons may register: PatronAccessChecker
/// reads this value and validates it against the patron's PatronageLevel on Customer before
/// allowing a VIPEventAttendee record to be created.
///
/// SponsorshipNo optionally links the event to a specific NamedEnclosureSponsorship so that
/// Founding-tier naming ceremonies are associated with the patron's sponsored enclosure.
/// </summary>
table 57043 VIPAccessEvent
{
    Caption = 'VIP Access Event';
    DataClassification = CustomerContent;
    LookupPageId = VIPAccessEventList;
    DrillDownPageId = VIPAccessEventList;

    fields
    {
        field(1; EventNo; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the unique identifier for this VIP access event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; EventType; Text[100])
        {
            Caption = 'Event Type';
            ToolTip = 'Specifies the type of exclusive experience (e.g., Research Briefing, Private Preserve Tour, Naming Ceremony).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; SponsorshipNo; Code[20])
        {
            Caption = 'Sponsorship No.';
            ToolTip = 'Specifies the named enclosure sponsorship this event is linked to, if applicable.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = NamedEnclosureSponsorship.SponsorshipNo;
        }
        field(4; EventDate; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the date on which this VIP experience will take place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; Capacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the maximum number of patrons who may attend this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(6; MinAccessTier; Enum PatronAccessTier)
        {
            Caption = 'Min. Access Tier';
            ToolTip = 'Specifies the minimum patron access tier required to register for this event. PatronAccessChecker enforces this during registration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the VIP experience and what patrons can expect.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; Status; Enum VIPAccessEventStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the event (Planned, Open, Full, Closed).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; RegistrationCount; Integer)
        {
            Caption = 'Registration Count';
            ToolTip = 'Specifies the number of patrons currently registered for this event.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = count(VIPEventAttendee where(EventNo = field(EventNo)));
            Editable = false;
        }
    }

    keys
    {
        key(PK; EventNo)
        {
            Clustered = true;
        }
        key(DateKey; EventDate, MinAccessTier)
        {
        }
        key(SponsorshipKey; SponsorshipNo, EventDate)
        {
        }
    }

    trigger OnInsert()
    begin
        if Status = Status::Planned then
            if EventDate < Today() then
                Error(EventDatePastErr, FieldCaption(EventDate));
    end;

    trigger OnModify()
    begin
        if Status = Status::Open then
            ValidateCapacity();
    end;

    local procedure ValidateCapacity()
    begin
        CalcFields(RegistrationCount);
        if (Capacity > 0) and (RegistrationCount >= Capacity) then
            Status := Status::Full;
    end;

    var
        EventDatePastErr: Label 'The %1 cannot be in the past when creating a new VIP Access Event.', Comment = '%1 = field caption';
}
