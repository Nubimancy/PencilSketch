namespace Nubimancy.PortalShop.Tours;

table 61008 TourVisitor
{
    Caption = 'Tour Visitor';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this tour visitor record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; TourNo; Code[20])
        {
            Caption = 'Tour No.';
            ToolTip = 'Specifies the tour this visitor is registered for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = DimensionTour;
        }
        field(3; VisitorName; Text[100])
        {
            Caption = 'Visitor Name';
            ToolTip = 'Specifies the full name of the visitor.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(4; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer number if this visitor is a registered customer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }
        field(5; VIPTier; Option)
        {
            Caption = 'VIP Tier';
            ToolTip = 'Specifies the VIP tier level for this visitor (Standard, Silver, Gold, Platinum).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Standard,Silver,Gold,Platinum;
            OptionCaption = 'Standard,Silver,Gold,Platinum';
        }
        field(6; SpecialRequirements; Text[500])
        {
            Caption = 'Special Requirements';
            ToolTip = 'Specifies any special requirements or accommodations needed for this visitor.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; CheckInStatus; Option)
        {
            Caption = 'Check-In Status';
            ToolTip = 'Specifies the check-in status of this visitor for the tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Registered,CheckedIn,NoShow,Cancelled;
            OptionCaption = 'Registered,Checked In,No-Show,Cancelled';
        }
        field(8; CheckInDateTime; DateTime)
        {
            Caption = 'Check-In Date/Time';
            ToolTip = 'Specifies the date and time this visitor checked in.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9; AccessSlotNo; Code[20])
        {
            Caption = 'Access Slot No.';
            ToolTip = 'Specifies the dimensional access slot assigned to this visitor.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = DimensionalAccessSlot;
        }
        field(10; RegistrationDate; Date)
        {
            Caption = 'Registration Date';
            ToolTip = 'Specifies the date this visitor was registered for the tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(Tour; TourNo, CheckInStatus)
        {
        }
        key(Customer; CustomerNo, TourNo)
        {
        }
    }
}
