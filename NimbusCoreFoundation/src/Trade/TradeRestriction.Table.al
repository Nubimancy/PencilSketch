namespace Nubimancy.CoreFoundation.Trade;

table 80030 TradeRestriction
{
    Caption = 'Trade Restriction';
    DataClassification = CustomerContent;
    DrillDownPageId = "Trade Restriction List";
    LookupPageId = "Trade Restriction List";

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; Country/RegionCode; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm where this trade restriction applies.';
        }
        field(11; ItemCategoryCode; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category".Code;
            ToolTip = 'Specifies the item category subject to this restriction.';
        }
        field(20; RestrictionType; Enum "Restriction Type")
        {
            Caption = 'Restriction Type';
            ToolTip = 'Specifies the type of restriction (Prohibited, Permit Required, Quantity Limited, Warning Only).';
        }
        field(21; RestrictionSeverity; Enum "Restriction Severity")
        {
            Caption = 'Restriction Severity';
            ToolTip = 'Specifies the severity level of this restriction.';
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this trade restriction.';
        }
        field(40; QuantityLimit; Decimal)
        {
            Caption = 'Quantity Limit';
            MinValue = 0;
            ToolTip = 'Specifies the maximum quantity allowed per order for Quantity Limited restrictions.';
        }
        field(50; EffectiveDate; Date)
        {
            Caption = 'Effective Date';
            ToolTip = 'Specifies when this restriction becomes effective.';
        }
        field(51; ExpiryDate; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies when this restriction expires.';
        }
        field(60; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
            ToolTip = 'Specifies whether this restriction is currently active.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(LookupKey; "Country/Region Code", "Item Category Code", "Restriction Type")
        {
        }
    }
}
