namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.Core.Geography;

table 55012 "Loyalty Program"
{
    Caption = 'Loyalty Program';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Program Code"; Code[20])
        {
            Caption = 'Program Code';
            ToolTip = 'Specifies the unique identifier for this loyalty program.';
            ApplicationArea = All;
        }
        field(10; "Program Name"; Text[100])
        {
            Caption = 'Program Name';
            ToolTip = 'Specifies the name of this loyalty program.';
            ApplicationArea = All;
        }
        field(11; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this loyalty program.';
            ApplicationArea = All;
        }
        field(20; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city where this program is offered.';
            ApplicationArea = All;
            TableRelation = City."City Code";
        }
        field(21; "Arena Code"; Code[20])
        {
            Caption = 'Arena Code';
            ToolTip = 'Specifies the arena for this loyalty program.';
            ApplicationArea = All;
        }
        field(30; "Tier Level"; Enum "Loyalty Tier")
        {
            Caption = 'Tier Level';
            ToolTip = 'Specifies the tier level for this program.';
            ApplicationArea = All;
        }
        field(31; "Points Threshold"; Integer)
        {
            Caption = 'Points Threshold';
            ToolTip = 'Specifies the points required to reach this tier.';
            ApplicationArea = All;
        }
        field(40; "Season Ticket Discount %"; Decimal)
        {
            Caption = 'Season Ticket Discount %';
            ToolTip = 'Specifies the discount percentage for season tickets.';
            ApplicationArea = All;
        }
        field(41; "Portal Priority Booking"; Boolean)
        {
            Caption = 'Portal Priority Booking';
            ToolTip = 'Specifies whether members get priority portal booking.';
            ApplicationArea = All;
        }
        field(42; "VIP Event Access"; Boolean)
        {
            Caption = 'VIP Event Access';
            ToolTip = 'Specifies whether members get VIP event access.';
            ApplicationArea = All;
        }
        field(50; "Active Members"; Integer)
        {
            Caption = 'Active Members';
            ToolTip = 'Specifies the number of active members in this program.';
            ApplicationArea = All;
            Editable = false;
        }
        field(51; Status; Enum "Program Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of this loyalty program.';
            ApplicationArea = All;
        }
    }

    keys
    {
        key(PK; "Program Code")
        {
            Clustered = true;
        }
        key(CityKey; "City Code", "Tier Level")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Program Code", "Program Name", "Tier Level", Status)
        {
        }
    }
}
