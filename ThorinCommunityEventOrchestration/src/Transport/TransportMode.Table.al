namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

table 64000 TransportMode
{
    Caption = 'Transport Mode';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this transport mode.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the transport mode.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Mode Type"; Enum TransportModeType)
        {
            Caption = 'Mode Type';
            ToolTip = 'Specifies the type of transport mode (Land, Sea, Portal, River, Mixed).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Cost per Mile"; Decimal)
        {
            Caption = 'Cost per Mile';
            ToolTip = 'Specifies the cost per mile for this transport mode.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(11; "Average Speed (MPH)"; Decimal)
        {
            Caption = 'Average Speed (MPH)';
            ToolTip = 'Specifies the average speed in miles per hour.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }
        field(12; "Capacity (Barrels)"; Integer)
        {
            Caption = 'Capacity (Barrels)';
            ToolTip = 'Specifies the maximum barrel capacity for this transport mode.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(20; "Preservation Capability"; Integer)
        {
            Caption = 'Preservation Capability';
            ToolTip = 'Specifies the preservation effectiveness rating (0-100) for this transport mode.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(21; "Weather Dependent"; Boolean)
        {
            Caption = 'Weather Dependent';
            ToolTip = 'Specifies if this transport mode is affected by weather conditions.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(22; "Seasonal Limitations"; Text[250])
        {
            Caption = 'Seasonal Limitations';
            ToolTip = 'Specifies any seasonal limitations for this transport mode.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; "Access Requirements"; Text[250])
        {
            Caption = 'Access Requirements';
            ToolTip = 'Specifies the infrastructure requirements for this transport mode (port, portal, road).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; "Security Level"; Option)
        {
            Caption = 'Security Level';
            ToolTip = 'Specifies the security level of this transport mode.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Low","Medium","High","Very High";
            OptionCaption = ' ,Low,Medium,High,Very High';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(ModeType; "Mode Type")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Mode Type")
        {
        }
    }
}
