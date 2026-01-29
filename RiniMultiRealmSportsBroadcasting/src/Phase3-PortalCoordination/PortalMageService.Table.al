namespace Nubimancy.SportsBroadcasting.Portal;

table 55004 "Portal Mage Service"
{
    Caption = 'Portal Mage Service';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this portal mage service.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; "Mage Name"; Text[100])
        {
            Caption = 'Mage Name';
            ToolTip = 'Specifies the name of the portal mage.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            ToolTip = 'Specifies the contact record for the portal mage.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(10; "Max Capacity Per Transport"; Integer)
        {
            Caption = 'Max Capacity Per Transport';
            ToolTip = 'Specifies the maximum number of people the mage can transport per portal opening.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(11; "Transports Per Day"; Integer)
        {
            Caption = 'Transports Per Day';
            ToolTip = 'Specifies the maximum number of portal transports the mage can perform per day.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(12; "Total Daily Capacity"; Integer)
        {
            Caption = 'Total Daily Capacity';
            ToolTip = 'Specifies the total daily capacity (capacity per transport x transports per day).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(20; "Cost Per Transport"; Decimal)
        {
            Caption = 'Cost Per Transport';
            ToolTip = 'Specifies the cost per portal transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(21; "Cost Per Person"; Decimal)
        {
            Caption = 'Cost Per Person';
            ToolTip = 'Specifies the cost per person transported.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(30; "Reliability Rating"; Decimal)
        {
            Caption = 'Reliability Rating';
            ToolTip = 'Specifies the reliability rating percentage of this portal mage.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(31; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this portal mage service is currently available.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(40; "Specialization"; Text[250])
        {
            Caption = 'Specialization';
            ToolTip = 'Specifies any specialization of this portal mage (e.g., long-distance, high-capacity).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(CapacityKey; "Total Daily Capacity")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Mage Name", "Total Daily Capacity")
        {
        }
    }

    trigger OnValidate()
    begin
        "Total Daily Capacity" := "Max Capacity Per Transport" * "Transports Per Day";
    end;
}
