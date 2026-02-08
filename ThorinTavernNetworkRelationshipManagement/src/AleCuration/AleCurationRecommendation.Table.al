namespace Nubimancy.TavernNetwork.AleCuration;

table 63003 AleCurationRecommendation
{
    Caption = 'Ale Curation Recommendation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this curation recommendation.';
        }
        field(2; CustomerNo.; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the tavern customer number.';
        }
        field(3; ItemNo.; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the recommended ale item number.';
        }
        field(10; RecommendationDate; Date)
        {
            Caption = 'Recommendation Date';
            ToolTip = 'Specifies the date this recommendation was generated.';
        }
        field(11; Status; Enum "Recommendation Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this recommendation (Pending, Approved, Rejected, Applied).';
        }
        field(12; Rationale; Text[250])
        {
            Caption = 'Rationale';
            ToolTip = 'Specifies the reasoning behind this ale recommendation.';
        }
        field(13; CulturalAlignmentScore; Decimal)
        {
            Caption = 'Cultural Alignment Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 10;
            ToolTip = 'Specifies how well this ale aligns with the tavern clientele and cultural context (0-10).';
        }
        field(14; ProjectedSalesVelocity; Decimal)
        {
            Caption = 'Projected Sales Velocity';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the projected average barrels per month if this recommendation is applied.';
        }
        field(15; ConfidenceScore; Decimal)
        {
            Caption = 'Confidence Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the engine confidence score for this recommendation (0-100%).';
        }
        field(16; SeasonCode; Code[10])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the season this recommendation applies to, if seasonal.';
        }
        field(17; RecommendationType; Option)
        {
            Caption = 'Recommendation Type';
            OptionMembers = " ",Add,Remove,Replace,Seasonal;
            OptionCaption = ' ,Add,Remove,Replace,Seasonal';
            ToolTip = 'Specifies the type of recommendation (Add, Remove, Replace, or Seasonal rotation).';
        }
        field(18; ReplaceItemNo.; Code[20])
        {
            Caption = 'Replace Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the ale item to be replaced, if this is a Replace recommendation.';
        }
        field(19; ReviewedBy; Code[50])
        {
            Caption = 'Reviewed By';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the user who reviewed this recommendation.';
        }
        field(20; ReviewDate; Date)
        {
            Caption = 'Review Date';
            ToolTip = 'Specifies the date this recommendation was reviewed.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(CustomerDate; "Customer No.", "Recommendation Date")
        {
        }
        key(StatusKey; Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer No.", "Item No.", Status, "Recommendation Date")
        {
        }
    }
}
