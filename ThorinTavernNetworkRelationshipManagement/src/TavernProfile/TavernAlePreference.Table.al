namespace Nubimancy.TavernNetwork.TavernProfile;

table 63000 "Tavern Ale Preference"
{
    Caption = 'Tavern Ale Preference';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this tavern ale preference record.';
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the tavern customer number.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the ale item number.';
        }
        field(10; "Preference Type"; Option)
        {
            Caption = 'Preference Type';
            OptionMembers = " ",Historical,Recommended,Excluded;
            OptionCaption = ' ,Historical,Recommended,Excluded';
            ToolTip = 'Specifies whether this is a historical preference, a system recommendation, or an excluded ale.';
        }
        field(11; "Sales Velocity"; Decimal)
        {
            Caption = 'Sales Velocity';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the average barrels sold per month for this ale at this tavern.';
        }
        field(12; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this preference applies to, if seasonal.';
        }
        field(13; "Cultural Alignment Score"; Decimal)
        {
            Caption = 'Cultural Alignment Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 10;
            ToolTip = 'Specifies how well this ale aligns with the tavern clientele and cultural context (0-10).';
        }
        field(14; "Customer Rating"; Decimal)
        {
            Caption = 'Customer Rating';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 5;
            ToolTip = 'Specifies the tavern owner rating for this ale (0-5).';
        }
        field(15; "Last Updated"; Date)
        {
            Caption = 'Last Updated';
            ToolTip = 'Specifies the date this preference record was last updated.';
        }
        field(16; "Recommendation Rationale"; Text[250])
        {
            Caption = 'Recommendation Rationale';
            ToolTip = 'Specifies the reason this ale was recommended for this tavern.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(CustomerItem; "Customer No.", "Item No.")
        {
        }
        key(CustomerType; "Customer No.", "Preference Type")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer No.", "Item No.", "Preference Type")
        {
        }
    }
}
