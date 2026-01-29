namespace Nubimancy.PortalShop.Gateway;

table 61001 "Gateway Maintenance Log"
{
    Caption = 'Gateway Maintenance Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this maintenance log.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Gateway Code"; Code[20])
        {
            Caption = 'Gateway Code';
            ToolTip = 'Specifies the portal gateway this maintenance log relates to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Portal Gateway";
        }
        field(3; "Maintenance Date"; Date)
        {
            Caption = 'Maintenance Date';
            ToolTip = 'Specifies the date the maintenance was performed or is scheduled.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Maintenance Time"; Time)
        {
            Caption = 'Maintenance Time';
            ToolTip = 'Specifies the time the maintenance is scheduled to begin.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Description"; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the maintenance performed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Portal Mage Code"; Code[20])
        {
            Caption = 'Portal Mage Code';
            ToolTip = 'Specifies the portal mage who performed or will perform this maintenance.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Completed"; Boolean)
        {
            Caption = 'Completed';
            ToolTip = 'Specifies whether this maintenance has been completed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Completion Date"; Date)
        {
            Caption = 'Completion Date';
            ToolTip = 'Specifies the date the maintenance was completed.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Estimated Duration (Hours)"; Decimal)
        {
            Caption = 'Estimated Duration (Hours)';
            ToolTip = 'Specifies the estimated duration of the maintenance in hours.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(10; "Cost"; Decimal)
        {
            Caption = 'Cost';
            ToolTip = 'Specifies the cost of the maintenance.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(11; "Notes"; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this maintenance.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Gateway; "Gateway Code", "Maintenance Date")
        {
        }
    }
}
