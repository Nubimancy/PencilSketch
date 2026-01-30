namespace Nubimancy.PatronAuction.Patronage;

table 57002 "Conservation Sponsorship"
{
    Caption = 'Conservation Sponsorship';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the sponsorship.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Patron No."; Code[20])
        {
            Caption = 'Patron No.';
            ToolTip = 'Specifies the customer number of the sponsoring patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(3; "Patron Name"; Text[100])
        {
            Caption = 'Patron Name';
            ToolTip = 'Specifies the name of the sponsoring patron.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Patron No.")));
            Editable = false;
        }
        field(4; "Program Name"; Text[100])
        {
            Caption = 'Program Name';
            ToolTip = 'Specifies the name of the conservation program being sponsored.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species associated with this conservation program.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Creature Code"; Code[20])
        {
            Caption = 'Creature Code';
            ToolTip = 'Specifies the specific creature sponsored, if applicable.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the start date of the sponsorship.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the end date of the sponsorship.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Annual Funding Amount"; Decimal)
        {
            Caption = 'Annual Funding Amount';
            ToolTip = 'Specifies the annual funding allocated to this program.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(10; "Harvesting Restriction"; Boolean)
        {
            Caption = 'Harvesting Restriction';
            ToolTip = 'Specifies whether harvesting is prohibited for the sponsored creature.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Status"; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the sponsorship.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Active,Completed,Cancelled;
            OptionCaption = 'Active,Completed,Cancelled';
        }
        field(12; "Conservation Outcome"; Text[250])
        {
            Caption = 'Conservation Outcome';
            ToolTip = 'Specifies the documented conservation outcomes achieved.';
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
        key(PatronKey; "Patron No.", "Program Name")
        {
        }
        key(CreatureKey; "Creature Code")
        {
        }
    }
}
