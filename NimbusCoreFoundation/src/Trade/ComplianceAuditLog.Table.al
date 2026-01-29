namespace Nubimancy.CoreFoundation.Trade;

table 80031 "Compliance Audit Log"
{
    Caption = 'Compliance Audit Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionMembers = " ","Sales Order","Sales Invoice","Transfer Order";
            OptionCaption = ' ,Sales Order,Sales Invoice,Transfer Order';
            ToolTip = 'Specifies the type of document that was validated.';
        }
        field(11; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the document number that was validated.';
        }
        field(20; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the destination realm.';
        }
        field(21; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category that triggered the check.';
        }
        field(30; "Restriction Type"; Enum "Restriction Type")
        {
            Caption = 'Restriction Type';
            ToolTip = 'Specifies the type of restriction that was matched.';
        }
        field(40; "Validation Result"; Option)
        {
            Caption = 'Validation Result';
            OptionMembers = Passed,Blocked,Warning,PendingApproval,Overridden;
            OptionCaption = 'Passed,Blocked,Warning,Pending Approval,Overridden';
            ToolTip = 'Specifies the result of the compliance check.';
        }
        field(50; "Validation Date"; DateTime)
        {
            Caption = 'Validation Date';
            ToolTip = 'Specifies when the compliance check was performed.';
        }
        field(60; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the user who triggered the validation.';
        }
        field(70; "Restriction Description"; Text[250])
        {
            Caption = 'Restriction Description';
            ToolTip = 'Specifies the description of the matched restriction.';
        }
        field(80; "Override Reason"; Text[250])
        {
            Caption = 'Override Reason';
            ToolTip = 'Specifies the reason given if the restriction was overridden.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(DocKey; "Document Type", "Document No.")
        {
        }
        key(DateKey; "Validation Date")
        {
        }
    }
}
