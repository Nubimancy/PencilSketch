namespace Nubimancy.CoreFoundation.Trade;

table 80033 "Hero Ethical Restriction"
{
    Caption = 'Hero Ethical Restriction';
    DataClassification = CustomerContent;
    DrillDownPageId = "Hero Ethical Restrictions";
    LookupPageId = "Hero Ethical Restrictions";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; "Hero Code"; Code[20])
        {
            Caption = 'Hero Code';
            NotBlank = true;
            ToolTip = 'Specifies the hero whose ethical standards impose this restriction.';
        }
        field(20; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category".Code;
            ToolTip = 'Specifies the item category subject to this ethical restriction.';
        }
        field(30; "Restriction Type"; Enum "Restriction Type")
        {
            Caption = 'Restriction Type';
            ToolTip = 'Specifies the type of ethical restriction.';
        }
        field(40; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the ethical rationale for this restriction.';
        }
        field(50; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this ethical restriction is currently enforced.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(HeroKey; "Hero Code", "Item Category Code")
        {
        }
    }
}
