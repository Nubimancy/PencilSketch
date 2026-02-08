namespace Nubimancy.CoreFoundation.Trade;

table 80031 ComplianceAuditLog
{
    Caption = 'Compliance Audit Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; DocumentType; Option)
        {
            Caption = 'Document Type';
            OptionMembers = " ","Sales Order","Sales Invoice","Transfer Order";
            OptionCaption = ' ,Sales Order,Sales Invoice,Transfer Order';
            ToolTip = 'Specifies the type of document that was validated.';
        }
        field(11; DocumentNo.; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the document number that was validated.';
        }
        field(20; Country/RegionCode; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the destination realm.';
        }
        field(21; ItemCategoryCode; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category that triggered the check.';
        }
        field(30; RestrictionType; Enum "Restriction Type")
        {
            Caption = 'Restriction Type';
            ToolTip = 'Specifies the type of restriction that was matched.';
        }
        field(40; ValidationResult; Option)
        {
            Caption = 'Validation Result';
            OptionMembers = Passed,Blocked,Warning,PendingApproval,Overridden;
            OptionCaption = 'Passed,Blocked,Warning,Pending Approval,Overridden';
            ToolTip = 'Specifies the result of the compliance check.';
        }
        field(50; ValidationDate; DateTime)
        {
            Caption = 'Validation Date';
            ToolTip = 'Specifies when the compliance check was performed.';
        }
        field(60; UserID; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            ToolTip = 'Specifies the user who triggered the validation.';
        }
        field(70; RestrictionDescription; Text[250])
        {
            Caption = 'Restriction Description';
            ToolTip = 'Specifies the description of the matched restriction.';
        }
        field(80; OverrideReason; Text[250])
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
