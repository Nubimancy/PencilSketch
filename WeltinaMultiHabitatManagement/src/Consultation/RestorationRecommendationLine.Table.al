namespace Nubimancy.MultiHabitat.Consultation;

/// <summary>
/// Stores structured deliverable content for a HabitatRestorationConsultation.
/// Each line represents a discrete recommendation with category, description, priority,
/// and estimated cost for the client's restoration planning.
/// </summary>
table 58016 RestorationRecommendationLine
{
    Caption = 'Restoration Recommendation Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; ConsultationNo.; Code[20])
        {
            Caption = 'Consultation No.';
            NotBlank = true;
            TableRelation = "Habitat Restoration Consultation".ConsultationNo.;
            ToolTip = 'Specifies the consultation record this recommendation line belongs to.';
        }
        field(2; LineNo.; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
            ToolTip = 'Specifies the line number for this recommendation within the consultation.';
        }
        field(10; RecommendationCategory; Text[50])
        {
            Caption = 'Recommendation Category';
            ToolTip = 'Specifies the category of this recommendation (e.g., Vegetation, Hydrology, Fauna, Invasive Species, Soil Health).';
        }
        field(11; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the full text of the recommendation.';
        }
        field(20; Priority; Integer)
        {
            Caption = 'Priority';
            MinValue = 1;
            MaxValue = 5;
            ToolTip = 'Specifies the priority of this recommendation (1 = highest, 5 = lowest).';
        }
        field(30; EstimatedCost; Decimal)
        {
            Caption = 'Estimated Cost';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the estimated cost to implement this recommendation.';
        }
        field(31; CurrencyCode; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
            ToolTip = 'Specifies the currency for the estimated cost.';
        }
        field(40; TimeframeMonths; Integer)
        {
            Caption = 'Timeframe (Months)';
            MinValue = 0;
            ToolTip = 'Specifies the recommended implementation timeframe in months.';
        }
    }

    keys
    {
        key(PK; ConsultationNo., LineNo.)
        {
            Clustered = true;
        }
        key(PriorityKey; ConsultationNo., Priority)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ConsultationNo., LineNo., RecommendationCategory, Priority)
        {
        }
    }
}
