namespace Nubimancy.TavernNetwork.TavernProfile;

table 63001 "Tavern Feedback"
{
    Caption = 'Tavern Feedback';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this feedback record.';
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the tavern customer number providing the feedback.';
        }
        field(3; "Feedback Date"; Date)
        {
            Caption = 'Feedback Date';
            ToolTip = 'Specifies the date this feedback was received.';
        }
        field(10; "Feedback Type"; Enum "Feedback Type")
        {
            Caption = 'Feedback Type';
            ToolTip = 'Specifies the category of feedback (Quality, Delivery, Selection, Service, General).';
        }
        field(11; "Satisfaction Rating"; Decimal)
        {
            Caption = 'Satisfaction Rating';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 5;
            ToolTip = 'Specifies the satisfaction rating (0-5 scale).';
        }
        field(12; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the detailed feedback description from the tavern.';
        }
        field(13; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the ale item this feedback relates to, if applicable.';
        }
        field(14; "Batch No."; Code[20])
        {
            Caption = 'Batch No.';
            ToolTip = 'Specifies the batch number this feedback relates to, if applicable.';
        }
        field(15; "Resolution Status"; Option)
        {
            Caption = 'Resolution Status';
            OptionMembers = Open,"In Progress",Resolved,Closed;
            OptionCaption = 'Open,In Progress,Resolved,Closed';
            ToolTip = 'Specifies the current resolution status of this feedback item.';
        }
        field(16; "Resolution Notes"; Text[250])
        {
            Caption = 'Resolution Notes';
            ToolTip = 'Specifies the resolution details for this feedback item.';
        }
        field(17; "Resolved Date"; Date)
        {
            Caption = 'Resolved Date';
            ToolTip = 'Specifies the date this feedback item was resolved.';
        }
        field(18; "Caskwarden Code"; Code[20])
        {
            Caption = 'Caskwarden Code';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the Caskwarden responsible for handling this feedback.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(CustomerDate; "Customer No.", "Feedback Date")
        {
        }
        key(TypeKey; "Feedback Type", "Resolution Status")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer No.", "Feedback Date", "Feedback Type", "Satisfaction Rating")
        {
        }
    }
}
