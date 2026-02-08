namespace Nubimancy.PatronAuction.Patronage;

table 57001 PatronagePledge
{
    Caption = 'Patronage Pledge';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the pledge.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; PatronNo.; Code[20])
        {
            Caption = 'Patron No.';
            ToolTip = 'Specifies the customer number of the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(3; PatronName; Text[100])
        {
            Caption = 'Patron Name';
            ToolTip = 'Specifies the name of the patron.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Patron No.")));
            Editable = false;
        }
        field(4; PledgeDate; Date)
        {
            Caption = 'Pledge Date';
            ToolTip = 'Specifies the date the pledge was made.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; PledgedAmount; Decimal)
        {
            Caption = 'Pledged Amount';
            ToolTip = 'Specifies the total amount pledged by the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(6; AmountReceived; Decimal)
        {
            Caption = 'Amount Received';
            ToolTip = 'Specifies the total amount received to date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(7; PaymentTerms; Text[50])
        {
            Caption = 'Payment Terms';
            ToolTip = 'Specifies the payment terms for this pledge.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; InstallmentFrequency; Option)
        {
            Caption = 'Installment Frequency';
            ToolTip = 'Specifies how often installment payments are expected.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = ' ',Monthly,Quarterly,Annually,'One-Time';
            OptionCaption = ' ,Monthly,Quarterly,Annually,One-Time';
        }
        field(9; NextPaymentDueDate; Date)
        {
            Caption = 'Next Payment Due Date';
            ToolTip = 'Specifies the date the next installment payment is due.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; PatronageTierCode; Code[20])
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
        field(12; RenewalDate; Date)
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
            SumIndexFields = "Pledged Amount", "Amount Received";
        }
    }
}
