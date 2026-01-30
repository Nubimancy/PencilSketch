namespace Nubimancy.PatronAuction.Compliance;

table 57040 "Standing Order"
{
    Caption = 'Standing Order';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the standing order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Buyer No."; Code[20])
        {
            Caption = 'Buyer No.';
            ToolTip = 'Specifies the institutional buyer customer number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(3; "Buyer Name"; Text[100])
        {
            Caption = 'Buyer Name';
            ToolTip = 'Specifies the name of the institutional buyer.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Buyer No.")));
            Editable = false;
        }
        field(4; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species for the standing order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Component Type"; Text[50])
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the component type requested.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Quantity Per Period"; Decimal)
        {
            Caption = 'Quantity Per Period';
            ToolTip = 'Specifies the quantity requested per period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(7; "Delivery Frequency"; Option)
        {
            Caption = 'Delivery Frequency';
            ToolTip = 'Specifies the delivery frequency.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Monthly,Quarterly,Annually;
            OptionCaption = 'Monthly,Quarterly,Annually';
        }
        field(8; "Next Delivery Date"; Date)
        {
            Caption = 'Next Delivery Date';
            ToolTip = 'Specifies the next scheduled delivery date.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Quantity Fulfilled"; Decimal)
        {
            Caption = 'Quantity Fulfilled';
            ToolTip = 'Specifies the quantity fulfilled in the current period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Status"; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the standing order status.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = Active,Suspended,Cancelled,Completed;
            OptionCaption = 'Active,Suspended,Cancelled,Completed';
        }
        field(11; "Compliance Verified"; Boolean)
        {
            Caption = 'Compliance Verified';
            ToolTip = 'Specifies whether trade compliance has been verified.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Ethical Restriction Check"; Text[100])
        {
            Caption = 'Ethical Restriction Check';
            ToolTip = 'Specifies the result of ethical restriction checks.';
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
        key(BuyerKey; "Buyer No.", "Species Code")
        {
        }
    }
}
