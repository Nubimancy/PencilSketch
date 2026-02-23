namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Records a patron's registration for a specific VIP access event.
/// Created by PatronAccessChecker after confirming the patron's PatronageLevel meets or
/// exceeds the event's MinAccessTier. The AccessTierAtRegistration field snapshots the
/// patron's tier at the time of registration for audit purposes, as a patron's tier may
/// change between registration and event attendance.
///
/// Table relation to VIPAccessEvent enforces referential integrity; the event's Status
/// must be Open at the time PatronAccessChecker attempts to create this record.
/// </summary>
table 57044 VIPEventAttendee
{
    Caption = 'VIP Event Attendee';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EventNo; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the VIP access event this registration belongs to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = VIPAccessEvent.EventNo;
            NotBlank = true;
        }
        field(2; PatronNo; Code[20])
        {
            Caption = 'Patron No.';
            ToolTip = 'Specifies the customer number of the registered patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
            NotBlank = true;
        }
        field(3; PatronName; Text[100])
        {
            Caption = 'Patron Name';
            ToolTip = 'Specifies the name of the registered patron (calculated from the Customer record).';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field(PatronNo)));
            Editable = false;
        }
        field(4; RegisteredDate; Date)
        {
            Caption = 'Registered Date';
            ToolTip = 'Specifies the date on which the patron was registered for this event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; Attended; Boolean)
        {
            Caption = 'Attended';
            ToolTip = 'Specifies whether the patron actually attended the event.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; AccessTierAtRegistration; Enum PatronAccessTier)
        {
            Caption = 'Access Tier at Registration';
            ToolTip = 'Specifies the patron access tier that was in effect when the registration was created. Captured for audit purposes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this patron registration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EventNo, PatronNo)
        {
            Clustered = true;
        }
        key(PatronKey; PatronNo, RegisteredDate)
        {
        }
        key(AttendanceKey; EventNo, Attended)
        {
        }
    }

    trigger OnInsert()
    begin
        if RegisteredDate = 0D then
            RegisteredDate := Today();
    end;
}
