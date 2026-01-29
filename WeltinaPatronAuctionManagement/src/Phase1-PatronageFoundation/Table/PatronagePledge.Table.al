namespace Nubimancy.PatronAuction.Patronage;

table 57001 "Patronage Pledge"
{
    Caption = 'Patronage Pledge';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the pledge.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Patron No."; Code[20])
        {
            Caption = 'Patron No.';
            ToolTip = 'Specifies the customer number of the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(3; "Patron Name"; Text[100])
        {
            Caption = 'Patron Name';
            ToolTip = 'Specifies the name of the patron.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Patron No.")));
            Editable = false;
        }
        field(4; "Pledge Date"; Date)
        {
            Caption = 'Pledge Date';
            ToolTip = 'Specifies the date the pledge was made.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Pledged Amount"; Decimal)
        {
            Caption = 'Pledged Amount';
            ToolTip = 'Specifies the total amount pledged by the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(6; "Amount Received"; Decimal)
        {
            Caption = 'Amount Received';
            ToolTip = 'Specifies the total amount received to date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(7; "Payment Terms"; Text[50])
        {
            Caption = 'Payment Terms';
            ToolTip = 'Specifies the payment terms for this pledge.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Installment Frequency"; Option)
        {
            Caption = 'Installment Frequency';
            ToolTip = 'Specifies how often installment payments are expected.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = ' ',Monthly,Quarterly,Annually,'One-Time';
            OptionCaption = ' ,Monthly,Quarterly,Annually,One-Time';
        }
        field(9; "Next Payment Due Date"; Date)
        {
            Caption = 'Next Payment Due Date';
            ToolTip = 'Specifies the date the next installment payment is due.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Patronage Tier Code"; Code[20])
        {
            Caption = 'Patronage Tier Code';
            ToolTip = 'Specifies the patronage tier associated with this pledge.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Patronage Tier".Code;
        }
        field(11; "Status"; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the pledge.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Active,Fulfilled,Cancelled,Overdue;
            OptionCaption = 'Active,Fulfilled,Cancelled,Overdue';
        }
        field(12; "Renewal Date"; Date)
        {
            Caption = 'Renewal Date';
            ToolTip = 'Specifies when the patronage pledge is due for renewal.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Notes"; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about the pledge.';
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
        key(PatronKey; "Patron No.", "Pledge Date")
        {
        }
    }
}
