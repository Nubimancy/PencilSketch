namespace Nubimancy.PortalShop.Tours;

table 61007 DimensionTour
{
    Caption = 'Dimension Tour';
    DataClassification = CustomerContent;
    LookupPageId = "Dimension Tour List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique number for this dimension tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; TourDate; Date)
        {
            Caption = 'Tour Date';
            ToolTip = 'Specifies the scheduled date for this dimension tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; TourTime; Time)
        {
            Caption = 'Tour Time';
            ToolTip = 'Specifies the scheduled start time for this dimension tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; TourType; Enum TourType)
        {
            Caption = 'Tour Type';
            ToolTip = 'Specifies the type of dimension tour (public group, VIP private, scholar access, or press visit).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; Capacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the maximum number of visitors allowed on this tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(6; GuideStaffNo; Code[20])
        {
            Caption = 'Guide Staff No.';
            ToolTip = 'Specifies the staff member assigned as the tour guide.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Status"; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Open,Confirmed,InProgress,Completed,Cancelled;
            OptionCaption = 'Open,Confirmed,In Progress,Completed,Cancelled';
        }
        field(8; PricePerVisitor; Decimal)
        {
            Caption = 'Price Per Visitor';
            ToolTip = 'Specifies the price charged per visitor for this tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(9; ConfirmedVisitors; Integer)
        {
            Caption = 'Confirmed Visitors';
            ToolTip = 'Specifies the number of visitors confirmed for this tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(10; DurationHours; Decimal)
        {
            Caption = 'Duration (Hours)';
            ToolTip = 'Specifies the expected duration of the tour in hours.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; DimensionZoneCode; Code[20])
        {
            Caption = 'Dimension Zone Code';
            ToolTip = 'Specifies the dimensional zone or area that will be visited on this tour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Description"; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description or special notes for this tour.';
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
        key(TourDate; TourDate, TourType)
        {
        }
        key(Status; "Status", TourDate)
        {
        }
    }
}
