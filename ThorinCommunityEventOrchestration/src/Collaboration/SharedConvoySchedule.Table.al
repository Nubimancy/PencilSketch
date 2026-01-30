namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;
using Nubimancy.CommunityEvent.Transport;

table 64010 "Shared Convoy Schedule"
{
    Caption = 'Shared Convoy Schedule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Convoy No."; Code[20])
        {
            Caption = 'Convoy No.';
            ToolTip = 'Specifies the unique identifier for this convoy schedule.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; Status; Enum ConvoyStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Origin Location Code"; Code[20])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the starting location for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(11; "Destination Location Code"; Code[20])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the destination location for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(12; "Route No."; Code[20])
        {
            Caption = 'Route No.';
            ToolTip = 'Specifies the route plan for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Multi-Modal Route Plan"."Route No.";
        }
        field(20; "Departure Date"; Date)
        {
            Caption = 'Departure Date';
            ToolTip = 'Specifies the scheduled departure date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Expected Arrival Date"; Date)
        {
            Caption = 'Expected Arrival Date';
            ToolTip = 'Specifies the expected arrival date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; "Actual Arrival Date"; Date)
        {
            Caption = 'Actual Arrival Date';
            ToolTip = 'Specifies the actual arrival date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Thorin Volume (Barrels)"; Integer)
        {
            Caption = 'Thorin Volume (Barrels)';
            ToolTip = 'Specifies the number of barrels from Thorin on this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Thorin Weight (lbs)"; Decimal)
        {
            Caption = 'Thorin Weight (lbs)';
            ToolTip = 'Specifies the total weight of Thorin cargo in pounds.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(32; "Bran Volume (Crates)"; Integer)
        {
            Caption = 'Bran Volume (Crates)';
            ToolTip = 'Specifies the number of crates from Bran on this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(33; "Bran Weight (lbs)"; Decimal)
        {
            Caption = 'Bran Weight (lbs)';
            ToolTip = 'Specifies the total weight of Bran cargo in pounds.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(40; "Total Convoy Cost"; Decimal)
        {
            Caption = 'Total Convoy Cost';
            ToolTip = 'Specifies the total cost for the convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(41; "Thorin Cost Allocation"; Decimal)
        {
            Caption = 'Thorin Cost Allocation';
            ToolTip = 'Specifies the cost allocated to Thorin.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(42; "Bran Cost Allocation"; Decimal)
        {
            Caption = 'Bran Cost Allocation';
            ToolTip = 'Specifies the cost allocated to Bran.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(50; "Shared Security Level"; Option)
        {
            Caption = 'Shared Security Level';
            ToolTip = 'Specifies the security level for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Low","Medium","High","Very High";
            OptionCaption = ' ,Low,Medium,High,Very High';
        }
        field(51; "Threat Assessment"; Text[250])
        {
            Caption = 'Threat Assessment';
            ToolTip = 'Specifies the threat assessment from Bran route intelligence.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Convoy No.")
        {
            Clustered = true;
        }
        key(Status; Status, "Departure Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Convoy No.", Description, Status, "Departure Date")
        {
        }
    }
}
