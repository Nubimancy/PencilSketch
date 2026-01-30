namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

table 64001 "Multi-Modal Route Plan"
{
    Caption = 'Multi-Modal Route Plan';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Route No."; Code[20])
        {
            Caption = 'Route No.';
            ToolTip = 'Specifies the unique identifier for this route plan.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Origin Location Code"; Code[20])
        {
            Caption = 'Origin Location Code';
            ToolTip = 'Specifies the starting location for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(4; "Destination Location Code"; Code[20])
        {
            Caption = 'Destination Location Code';
            ToolTip = 'Specifies the destination location for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(10; "Total Distance (Miles)"; Decimal)
        {
            Caption = 'Total Distance (Miles)';
            ToolTip = 'Specifies the total distance in miles for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(11; "Total Duration (Days)"; Decimal)
        {
            Caption = 'Total Duration (Days)';
            ToolTip = 'Specifies the total estimated duration in days.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(12; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            ToolTip = 'Specifies the total estimated cost for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(13; "Preservation Forecast %"; Decimal)
        {
            Caption = 'Preservation Forecast %';
            ToolTip = 'Specifies the estimated preservation effectiveness at destination (0-100).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(20; "Primary Route"; Boolean)
        {
            Caption = 'Primary Route';
            ToolTip = 'Specifies if this is the primary recommended route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Backup Route"; Boolean)
        {
            Caption = 'Backup Route';
            ToolTip = 'Specifies if this is a backup alternative route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; "Backup for Route No."; Code[20])
        {
            Caption = 'Backup for Route No.';
            ToolTip = 'Specifies the route that this serves as a backup for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Multi-Modal Route Plan"."Route No.";
        }
        field(30; "Weather Sensitive"; Boolean)
        {
            Caption = 'Weather Sensitive';
            ToolTip = 'Specifies if this route is affected by weather conditions.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Current Weather Status"; Option)
        {
            Caption = 'Current Weather Status';
            ToolTip = 'Specifies the current weather status for this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Clear","Moderate","Severe","Impassable";
            OptionCaption = ' ,Clear,Moderate,Severe,Impassable';
        }
        field(40; "Last Updated"; DateTime)
        {
            Caption = 'Last Updated';
            ToolTip = 'Specifies when this route plan was last updated.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Route No.")
        {
            Clustered = true;
        }
        key(Locations; "Origin Location Code", "Destination Location Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Route No.", Description, "Origin Location Code", "Destination Location Code")
        {
        }
    }
}
