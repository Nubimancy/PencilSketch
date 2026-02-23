namespace Nubimancy.PortalShop.Appointments;

table 61010 ConsultationAppointment
{
    Caption = 'Consultation Appointment';
    DataClassification = CustomerContent;
    LookupPageId = "Consultation Appointment List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique number for this consultation appointment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; ShopLocationCode; Code[10])
        {
            Caption = 'Shop Location Code';
            ToolTip = 'Specifies the shop location where this consultation will take place.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(3; StaffMemberNo; Code[20])
        {
            Caption = 'Staff Member No.';
            ToolTip = 'Specifies the staff member conducting the consultation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer attending the consultation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(5; AppointmentDate; Date)
        {
            Caption = 'Appointment Date';
            ToolTip = 'Specifies the date of the consultation appointment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; TimeSlot; Time)
        {
            Caption = 'Time Slot';
            ToolTip = 'Specifies the start time of the consultation appointment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; DurationMinutes; Integer)
        {
            Caption = 'Duration (Minutes)';
            ToolTip = 'Specifies the expected duration of the consultation in minutes.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 15;
            InitValue = 60;
        }
        field(8; Topic; Text[250])
        {
            Caption = 'Topic';
            ToolTip = 'Specifies the main topic or purpose of the consultation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; Outcome; Text[500])
        {
            Caption = 'Outcome';
            ToolTip = 'Specifies the recorded outcome or notes from the completed consultation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Status"; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this consultation appointment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Scheduled,Confirmed,Completed,NoShow,Cancelled;
            OptionCaption = 'Scheduled,Confirmed,Completed,No-Show,Cancelled';
        }
        field(11; CreatedDate; Date)
        {
            Caption = 'Created Date';
            ToolTip = 'Specifies the date this appointment was created.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(12; "Notes"; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes or preparation information for this appointment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(StaffDate; StaffMemberNo, ShopLocationCode, AppointmentDate, TimeSlot)
        {
        }
        key(CustomerDate; CustomerNo, AppointmentDate)
        {
        }
        key(LocationDate; ShopLocationCode, AppointmentDate, "Status")
        {
        }
    }
}
