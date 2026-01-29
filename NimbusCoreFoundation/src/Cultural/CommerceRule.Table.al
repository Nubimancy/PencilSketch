namespace Nubimancy.CoreFoundation.Cultural;

using Nubimancy.CoreFoundation.Geographic;

table 80021 "Commerce Rule"
{
    Caption = 'Commerce Rule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the realm this commerce rule applies to.';
        }
        field(11; "City Code"; Code[20])
        {
            Caption = 'City Code';
            TableRelation = City.Code;
            ToolTip = 'Specifies the city this rule applies to. If blank, applies to the entire realm.';
        }
        field(20; "Rule Type"; Option)
        {
            Caption = 'Rule Type';
            OptionMembers = " ",TradeRestriction,CustomsRequirement,EtiquetteRequirement,LegalFramework;
            OptionCaption = ' ,Trade Restriction,Customs Requirement,Etiquette Requirement,Legal Framework';
            ToolTip = 'Specifies the type of commerce rule.';
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the commerce rule and its requirements.';
        }
        field(40; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category".Code;
            ToolTip = 'Specifies the item category this rule applies to. If blank, applies to all items.';
        }
        field(50; "Effective Date"; Date)
        {
            Caption = 'Effective Date';
            ToolTip = 'Specifies the date from which this rule becomes effective.';
        }
        field(51; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies the date after which this rule is no longer in effect.';
        }
        field(60; Blocked; Boolean)
        {
            Caption = 'Blocked';
            ToolTip = 'Specifies whether transactions violating this rule are blocked or only generate warnings.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(RealmCityKey; "Country/Region Code", "City Code", "Rule Type")
        {
        }
        key(ItemCatKey; "Item Category Code")
        {
        }
    }
}
