namespace Nubimancy.CoreFoundation.Hero;

/// <summary>
/// Records diplomatic standing for a hero in a specific kingdom.
/// Read by permit-access logic in BranMysticalRoutePlanning to determine eligibility
/// for contested route crossings and to adjust customs processing time multipliers.
/// </summary>
table 80054 HeroDiplomaticStatus
{
    Caption = 'Hero Diplomatic Status';
    DataClassification = CustomerContent;

    fields
    {
        field(1; HeroCode; Code[20])
        {
            Caption = 'Hero Code';
            ToolTip = 'Specifies the hero whose diplomatic standing is recorded.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; KingdomCode; Code[10])
        {
            Caption = 'Kingdom Code';
            ToolTip = 'Specifies the kingdom or realm for which this diplomatic status applies.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Country/Region".Code;
        }
        field(10; Status; Enum HeroDiplomaticStatusLevel)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the hero''s recognised diplomatic standing in this kingdom.';
            DataClassification = CustomerContent;
        }
        field(11; NeutralStatus; Boolean)
        {
            Caption = 'Neutral Status';
            ToolTip = 'Specifies whether the hero holds formal neutral status recognised by this kingdom, enabling passage through contested territories.';
            DataClassification = CustomerContent;
        }
        field(20; RecognisedSince; Date)
        {
            Caption = 'Recognised Since';
            ToolTip = 'Specifies the date from which this diplomatic status has been recognised.';
            DataClassification = CustomerContent;
        }
        field(30; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional context for this diplomatic relationship.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; HeroCode, KingdomCode)
        {
            Clustered = true;
        }
        key(KingdomKey; KingdomCode)
        {
        }
        key(NeutralKey; HeroCode, NeutralStatus)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; HeroCode, KingdomCode, Status, NeutralStatus)
        {
        }
    }
}
