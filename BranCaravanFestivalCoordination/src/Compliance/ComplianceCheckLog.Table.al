namespace Nubimancy.CaravanFestival.Compliance;

using Nubimancy.CaravanFestival.MarketAnalysis;

table 52011 "Compliance Check Log"
{
    Caption = 'Compliance Check Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this compliance check.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; "Document Type"; Option)
        {
            Caption = 'Document Type';
            ToolTip = 'Specifies the type of document that was checked.';
            DataClassification = CustomerContent;
            OptionMembers = " ","Sales Order","Transfer Order","Purchase Order";
            OptionCaption = ' ,Sales Order,Transfer Order,Purchase Order';
        }
        field(11; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the document number that was checked.';
            DataClassification = CustomerContent;
        }
        field(20; "Check Date"; DateTime)
        {
            Caption = 'Check Date';
            ToolTip = 'Specifies the date and time the compliance check was performed.';
            DataClassification = CustomerContent;
        }
        field(21; "Checked By"; Code[50])
        {
            Caption = 'Checked By';
            ToolTip = 'Specifies the user who performed or triggered the compliance check.';
            DataClassification = CustomerContent;
        }
        field(30; "Compliance Status"; Enum "Compliance Status")
        {
            Caption = 'Compliance Status';
            ToolTip = 'Specifies the result of the compliance check.';
            DataClassification = CustomerContent;
        }
        field(31; "Rule No."; Code[20])
        {
            Caption = 'Rule No.';
            ToolTip = 'Specifies the compliance rule that was evaluated.';
            DataClassification = CustomerContent;
            TableRelation = "Cultural Compliance Rule"."Rule No.";
        }
        field(40; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            ToolTip = 'Specifies the realm for the compliance check.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(41; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city for the compliance check.';
            DataClassification = CustomerContent;
        }
        field(50; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item that was checked.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(51; "Item Category Code"; Code[20])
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
        field(70; "Violation Description"; Text[500])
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
