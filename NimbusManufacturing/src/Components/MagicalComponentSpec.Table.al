namespace Nimbus.Manufacturing.Components;

table 83001 MagicalComponentSpec
{
    Caption = 'Magical Component Specification';
    DataClassification = CustomerContent;
    LookupPageId = MagicalComponentSpecList;
    DrillDownPageId = MagicalComponentSpecList;

    fields
    {
        field(1; No; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(2; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            DataClassification = CustomerContent;
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(10; MagicalSchool; Text[50])
        {
            Caption = 'Magical School';
            DataClassification = CustomerContent;
        }
        field(11; ElementalAffinity; Text[50])
        {
            Caption = 'Elemental Affinity';
            DataClassification = CustomerContent;
        }
        field(12; InherentPotency; Integer)
        {
            Caption = 'Inherent Potency';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(20; HarvestSeason; Text[30])
        {
            Caption = 'Harvest Season';
            DataClassification = CustomerContent;
        }
        field(21; OptimalMoonPhase; Text[30])
        {
            Caption = 'Optimal Moon Phase';
            DataClassification = CustomerContent;
        }
        field(22; StorageRequirements; Text[250])
        {
            Caption = 'Storage Requirements';
            DataClassification = CustomerContent;
        }
        field(30; DegradationRate; Decimal)
        {
            Caption = 'Degradation Rate';
            DataClassification = CustomerContent;
        }
        field(31; ShelfLifeDays; Integer)
        {
            Caption = 'Shelf Life (Days)';
            DataClassification = CustomerContent;
        }
        field(40; Rarity; Option)
        {
            Caption = 'Rarity';
            OptionMembers = Common,Uncommon,Rare,VeryRare,Legendary;
            OptionCaption = 'Common,Uncommon,Rare,Very Rare,Legendary';
            DataClassification = CustomerContent;
        }
        field(41; SourceLocation; Text[100])
        {
            Caption = 'Source Location';
            DataClassification = CustomerContent;
        }
        field(50; HandlingInstructions; Text[250])
        {
            Caption = 'Handling Instructions';
            DataClassification = CustomerContent;
        }
        field(51; SafetyWarnings; Text[250])
        {
            Caption = 'Safety Warnings';
            DataClassification = CustomerContent;
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; No)
        {
            Clustered = true;
        }
        key(Item; ItemNo)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime;
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime;
    end;
}
