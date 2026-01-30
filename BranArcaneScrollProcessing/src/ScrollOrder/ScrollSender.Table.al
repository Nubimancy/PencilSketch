namespace Nubimancy.ArcaneScroll.ScrollOrder;

table 51005 "Scroll Sender"
{
    Caption = 'Scroll Sender';
    DataClassification = CustomerContent;
    LookupPageId = "Scroll Sender Registry";
    DrillDownPageId = "Scroll Sender Registry";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the scroll sender.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; "Name"; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the scroll sender.';
            DataClassification = CustomerContent;
        }
        field(3; "Authentication Key"; Text[250])
        {
            Caption = 'Authentication Key';
            ToolTip = 'Specifies the authentication key used to validate scrolls from this sender.';
            DataClassification = CustomerContent;
        }
        field(4; "Realm"; Text[100])
        {
            Caption = 'Realm';
            ToolTip = 'Specifies the realm the scroll sender operates from.';
            DataClassification = CustomerContent;
        }
        field(5; "Contact Name"; Text[100])
        {
            Caption = 'Contact Name';
            ToolTip = 'Specifies the contact name for this scroll sender.';
            DataClassification = CustomerContent;
        }
        field(6; "Enabled"; Boolean)
        {
            Caption = 'Enabled';
            ToolTip = 'Specifies whether this scroll sender is active and can submit orders.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(7; "Total Scrolls Received"; Integer)
        {
            Caption = 'Total Scrolls Received';
            ToolTip = 'Specifies the total number of scrolls received from this sender.';
            DataClassification = CustomerContent;
        }
        field(8; "Last Scroll Date"; Date)
        {
            Caption = 'Last Scroll Date';
            ToolTip = 'Specifies the date of the last scroll received from this sender.';
            DataClassification = CustomerContent;
        }
        field(9; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer number linked to this scroll sender.';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
