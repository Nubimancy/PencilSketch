namespace Nubimancy.CaravanFestival.Opportunity;

using Nubimancy.CaravanFestival.MarketAnalysis;

table 52031 "Competitive Intelligence"
{
    Caption = 'Competitive Intelligence';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city for this competitive intelligence.';
            DataClassification = CustomerContent;
        }
        field(11; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category.';
            DataClassification = CustomerContent;
            TableRelation = "Item Category".Code;
        }
        field(20; "Competitor Name"; Text[100])
        {
            Caption = 'Competitor Name';
            ToolTip = 'Specifies the name of the competitor.';
            DataClassification = CustomerContent;
        }
        field(30; "Estimated Market Share Pct"; Decimal)
        {
            Caption = 'Estimated Market Share %';
            ToolTip = 'Specifies the estimated market share of this competitor.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(31; "Our Market Share Pct"; Decimal)
        {
            Caption = 'Our Market Share %';
            ToolTip = 'Specifies our estimated market share in this city for this category.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(40; "Competitor Price Level"; Option)
        {
            Caption = 'Competitor Price Level';
            ToolTip = 'Specifies the competitor pricing level relative to market average.';
            DataClassification = CustomerContent;
            OptionMembers = " ","Below Average",Average,"Above Average",Premium;
            OptionCaption = ' ,Below Average,Average,Above Average,Premium';
        }
        field(50; Strength; Text[250])
        {
            Caption = 'Strength';
            ToolTip = 'Specifies the competitor known strengths.';
            DataClassification = CustomerContent;
        }
        field(51; Weakness; Text[250])
        {
            Caption = 'Weakness';
            ToolTip = 'Specifies the competitor known weaknesses.';
            DataClassification = CustomerContent;
        }
        field(60; "Last Updated"; Date)
        {
            Caption = 'Last Updated';
            ToolTip = 'Specifies when this intelligence was last updated.';
            DataClassification = CustomerContent;
        }
        field(70; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this competitor is currently active.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(CityKey; "City Code", "Item Category Code")
        {
        }
        key(CompetitorKey; "Competitor Name", "City Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Competitor Name", "City Code", "Estimated Market Share Pct")
        {
        }
    }
}
