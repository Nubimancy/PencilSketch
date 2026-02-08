namespace Nubimancy.CreatureCare.Species;

table 56002 SpeciesCompatibilityMatrix
{
    Caption = 'Species Compatibility Matrix';
    DataClassification = CustomerContent;

    fields
    {
        field(1; SpeciesCodeA; Code[20])
        {
            Caption = 'Species Code A';
            ToolTip = 'Specifies the first species in the compatibility pairing.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(2; SpeciesCodeB; Code[20])
        {
            Caption = 'Species Code B';
            ToolTip = 'Specifies the second species in the compatibility pairing.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(10; CompatibilityRating; Enum "Compatibility Rating")
        {
            Caption = 'Compatibility Rating';
            ToolTip = 'Specifies the safety rating for housing these species together.';
        }
        field(11; RatingReason; Text[250])
        {
            Caption = 'Rating Reason';
            ToolTip = 'Specifies the reason for the assigned compatibility rating.';
        }
        field(20; DietCompatible; Boolean)
        {
            Caption = 'Diet Compatible';
            ToolTip = 'Specifies whether the two species have compatible dietary needs.';
        }
        field(21; TemperatureCompatible; Boolean)
        {
            Caption = 'Temperature Compatible';
            ToolTip = 'Specifies whether the two species have overlapping temperature requirements.';
        }
        field(22; TemperamentCompatible; Boolean)
        {
            Caption = 'Temperament Compatible';
            ToolTip = 'Specifies whether the two species have compatible temperaments.';
        }
        field(30; SupervisionNotes; Text[250])
        {
            Caption = 'Supervision Notes';
            ToolTip = 'Specifies any supervision requirements when these species share an enclosure.';
        }
    }

    keys
    {
        key(PK; "Species Code A", "Species Code B")
        {
            Clustered = true;
        }
    }
}
