namespace Nubimancy.CaravanFestival.Compliance;

using Nubimancy.CaravanFestival.MarketAnalysis;

table 52010 "Cultural Compliance Rule"
{
    Caption = 'Cultural Compliance Rule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Rule No."; Code[20])
        {
            Caption = 'Rule No.';
            ToolTip = 'Specifies the unique rule number for this cultural compliance rule.';
            DataClassification = CustomerContent;
        }
        field(10; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the cultural compliance rule.';
            DataClassification = CustomerContent;
        }
        field(20; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            ToolTip = 'Specifies the realm this rule applies to.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(21; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city this rule applies to. Blank means realm-wide.';
            DataClassification = CustomerContent;
        }
        field(30; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category affected by this rule.';
            DataClassification = CustomerContent;
            TableRelation = "Item Category".Code;
        }
        field(31; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the specific item affected. Blank means all items in category.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(40; Prohibited; Boolean)
        {
            Caption = 'Prohibited';
            ToolTip = 'Specifies whether the item/category is completely prohibited.';
            DataClassification = CustomerContent;
        }
        field(41; "Permit Required"; Boolean)
        {
            Caption = 'Permit Required';
            ToolTip = 'Specifies whether a special permit is required for trade.';
            DataClassification = CustomerContent;
        }
        field(42; "Customs Clearance Required"; Boolean)
        {
            Caption = 'Customs Clearance Required';
            ToolTip = 'Specifies whether customs clearance is required at borders.';
            DataClassification = CustomerContent;
        }
        field(50; "Customs Fee"; Decimal)
        {
            Caption = 'Customs Fee';
            ToolTip = 'Specifies the customs fee amount if clearance is required.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(51; "Customs Delay Days"; Integer)
        {
            Caption = 'Customs Delay Days';
            ToolTip = 'Specifies the number of delay days for customs clearance.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(60; "Effective Date"; Date)
        {
            Caption = 'Effective Date';
            ToolTip = 'Specifies the date this rule becomes effective.';
            DataClassification = CustomerContent;
        }
        field(61; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies the date this rule expires. Blank means no expiry.';
            DataClassification = CustomerContent;
        }
        field(70; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this rule is currently active.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
    }

    keys
    {
        key(PK; "Rule No.")
        {
            Clustered = true;
        }
        key(RealmCity; "Country/Region Code", "City Code", "Item Category Code")
        {
        }
        key(ItemKey; "Item No.", "Country/Region Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Rule No.", Description, "Country/Region Code")
        {
        }
    }
}
