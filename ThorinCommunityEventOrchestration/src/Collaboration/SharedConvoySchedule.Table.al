namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;
using Nubimancy.CommunityEvent.Transport;

table 64010 SharedConvoySchedule
{
    Caption = 'Shared Convoy Schedule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ConvoyNo; Code[20])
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
        field(10; OriginLocationCode; Code[20])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the starting location for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(11; DestinationLocationCode; Code[20])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the destination location for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(12; RouteNo; Code[20])
        {
            Caption = 'Route No.';
            ToolTip = 'Specifies the route plan for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = MultiModalRoutePlan.RouteNo;
        }
        field(20; DepartureDate; Date)
        {
            Caption = 'Departure Date';
            ToolTip = 'Specifies the scheduled departure date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; ExpectedArrivalDate; Date)
        {
            Caption = 'Expected Arrival Date';
            ToolTip = 'Specifies the expected arrival date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; ActualArrivalDate; Date)
        {
            Caption = 'Actual Arrival Date';
            ToolTip = 'Specifies the actual arrival date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; ThorinVolumeBarrels; Integer)
        {
            Caption = 'Thorin Volume (Barrels)';
            ToolTip = 'Specifies the number of barrels from Thorin on this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; ThorinWeightLbs; Decimal)
        {
            Caption = 'Thorin Weight (lbs)';
            ToolTip = 'Specifies the total weight of Thorin cargo in pounds.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(32; BranVolumeCrates; Integer)
        {
            Caption = 'Bran Volume (Crates)';
            ToolTip = 'Specifies the number of crates from Bran on this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(33; BranWeightLbs; Decimal)
        {
            Caption = 'Bran Weight (lbs)';
            ToolTip = 'Specifies the total weight of Bran cargo in pounds.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(40; TotalConvoyCost; Decimal)
        {
            Caption = 'Total Convoy Cost';
            ToolTip = 'Specifies the total cost for the convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(41; ThorinCostAllocation; Decimal)
        {
            Caption = 'Thorin Cost Allocation';
            ToolTip = 'Specifies the cost allocated to Thorin.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(42; BranCostAllocation; Decimal)
        {
            Caption = 'Bran Cost Allocation';
            ToolTip = 'Specifies the cost allocated to Bran.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(50; SharedSecurityLevel; Option)
        {
            Caption = 'Shared Security Level';
            ToolTip = 'Specifies the security level for this convoy.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Low","Medium","High","Very High";
            OptionCaption = ' ,Low,Medium,High,Very High';
        }
        field(51; ThreatAssessment; Text[250])
        {
            Caption = 'Threat Assessment';
            ToolTip = 'Specifies the threat assessment from Bran route intelligence.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ConvoyNo)
        {
            Clustered = true;
        }
        key(Status; Status, DepartureDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ConvoyNo, Description, Status, DepartureDate)
        {
        }
    }
}
