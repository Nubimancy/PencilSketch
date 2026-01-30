namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

table 64012 "Cross-Guild Assignment"
{
    Caption = 'Cross-Guild Assignment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Assignment No."; Code[20])
        {
            Caption = 'Assignment No.';
            ToolTip = 'Specifies the unique identifier for this assignment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; "Convoy No."; Code[20])
        {
            Caption = 'Convoy No.';
            ToolTip = 'Specifies the convoy this assignment is for.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Shared Convoy Schedule"."Convoy No.";
        }
        field(10; "Alebound Courier Code"; Code[20])
        {
            Caption = 'Alebound Courier Code';
            ToolTip = 'Specifies the Alebound Courier assigned to this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Alebound Courier Name"; Text[100])
        {
            Caption = 'Alebound Courier Name';
            ToolTip = 'Specifies the name of the Alebound Courier.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Caravan Captain Code"; Code[20])
        {
            Caption = 'Caravan Captain Code';
            ToolTip = 'Specifies the Caravan Captain assigned to this route.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Caravan Captain Name"; Text[100])
        {
            Caption = 'Caravan Captain Name';
            ToolTip = 'Specifies the name of the Caravan Captain.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Assignment Date"; Date)
        {
            Caption = 'Assignment Date';
            ToolTip = 'Specifies the date of the assignment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; "Route Segment"; Text[100])
        {
            Caption = 'Route Segment';
            ToolTip = 'Specifies the route segment for this assignment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Performance Rating"; Integer)
        {
            Caption = 'Performance Rating';
            ToolTip = 'Specifies the performance rating for this assignment (1-10).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 10;
        }
        field(31; "Collaboration Notes"; Text[250])
        {
            Caption = 'Collaboration Notes';
            ToolTip = 'Specifies notes about the collaboration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; "Issues Encountered"; Text[250])
        {
            Caption = 'Issues Encountered';
            ToolTip = 'Specifies any issues encountered during the assignment.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Assignment No.")
        {
            Clustered = true;
        }
        key(Convoy; "Convoy No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Assignment No.", "Convoy No.", "Alebound Courier Name", "Caravan Captain Name")
        {
        }
    }
}
