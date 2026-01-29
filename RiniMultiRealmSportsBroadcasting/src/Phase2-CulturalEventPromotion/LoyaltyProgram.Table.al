namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.CoreFoundation.Geographic;

table 55002 "Loyalty Program"
{
    Caption = 'Loyalty Program';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this loyalty program record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            ToolTip = 'Specifies the contact associated with this loyalty membership.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(3; "Contact Name"; Text[100])
        {
            Caption = 'Contact Name';
            ToolTip = 'Specifies the name of the loyalty program member.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the home arena city for this loyalty member.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = City.Code;
        }
        field(10; "Loyalty Tier"; Enum "Loyalty Tier")
        {
            Caption = 'Loyalty Tier';
            ToolTip = 'Specifies the loyalty tier level of this member.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Loyalty Points"; Integer)
        {
            Caption = 'Loyalty Points';
            ToolTip = 'Specifies the accumulated loyalty points.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(20; "Season Ticket Holder"; Boolean)
        {
            Caption = 'Season Ticket Holder';
            ToolTip = 'Specifies whether this member holds a season ticket.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Season Code"; Code[20])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season for the ticket.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Enrollment Date"; Date)
        {
            Caption = 'Enrollment Date';
            ToolTip = 'Specifies the date the member enrolled in the loyalty program.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies the expiration date of the loyalty membership.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(40; "Events Attended"; Integer)
        {
            Caption = 'Events Attended';
            ToolTip = 'Specifies the total number of events attended by this member.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(41; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this loyalty membership is currently active.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            InitValue = true;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ContactKey; "Contact No.", "City Code")
        {
        }
        key(TierKey; "Loyalty Tier", "City Code")
        {
        }
        key(CityKey; "City Code", Active)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Contact Name", "Loyalty Tier", "City Code")
        {
        }
    }
}
