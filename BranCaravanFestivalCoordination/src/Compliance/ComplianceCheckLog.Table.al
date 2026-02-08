namespace Nubimancy.CaravanFestival.Compliance;

using Nubimancy.CaravanFestival.MarketAnalysis;

table 52011 ComplianceCheckLog
{
    Caption = 'Compliance Check Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this compliance check.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; DocumentType; Option)
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the type of document that was checked.';
            DataClassification = CustomerContent;
            OptionMembers = " ","Sales Order","Transfer Order","Purchase Order";
            OptionCaption = ' ,Sales Order,Transfer Order,Purchase Order';
        }
        field(11; DocumentNo.; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the document number that was checked.';
            DataClassification = CustomerContent;
        }
        field(20; CheckDate; DateTime)
        {
            Caption = 'Check Date';
            ToolTip = 'Specifies the date and time the compliance check was performed.';
            DataClassification = CustomerContent;
        }
        field(21; CheckedBy; Code[50])
        {
            Caption = 'Checked By';
            ToolTip = 'Specifies the user who performed or triggered the compliance check.';
            DataClassification = CustomerContent;
        }
        field(30; ComplianceStatus; Enum "Compliance Status")
        {
            Caption = 'Compliance Status';
            ToolTip = 'Specifies the result of the compliance check.';
            DataClassification = CustomerContent;
        }
        field(31; RuleNo.; Code[20])
        {
            Caption = 'Rule No.';
            ToolTip = 'Specifies the compliance rule that was evaluated.';
            DataClassification = CustomerContent;
            TableRelation = "Cultural Compliance Rule"."Rule No.";
        }
        field(40; Country/RegionCode; Code[10])
        {
            Caption = 'Country/Region Code';
            ToolTip = 'Specifies the realm for the compliance check.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(41; CityCode; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city for the compliance check.';
            DataClassification = CustomerContent;
        }
        field(50; ItemNo.; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item that was checked.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(51; ItemCategoryCode; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category that was checked.';
            DataClassification = CustomerContent;
            TableRelation = "Item Category".Code;
        }
        field(60; Reason; Text[250])
        {
            Caption = 'Reason';
            ToolTip = 'Specifies the reason for the compliance check result.';
            DataClassification = CustomerContent;
        }
        field(70; ViolationDescription; Text[500])
        {
            Caption = 'Violation Description';
            ToolTip = 'Specifies details of any compliance violation found.';
            DataClassification = CustomerContent;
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
        key(StatusKey; "Compliance Status", "Check Date")
        {
        }
        key(RuleKey; "Rule No.")
        {
        }
    }
}
