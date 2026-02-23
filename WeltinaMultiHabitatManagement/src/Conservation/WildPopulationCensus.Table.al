namespace Nubimancy.MultiHabitat.Conservation;

using Nubimancy.MultiHabitat.Warden;

/// <summary>
/// Records field population surveys of wild creature populations independent of
/// in-preserve creature records. Links to WardenTerritory for geographic context so
/// that Weltina's conservation data includes wild population trends, not just in-preserve counts.
/// </summary>
table 58011 WildPopulationCensus
{
    Caption = 'Wild Population Census';
    DataClassification = CustomerContent;
    DrillDownPageId = WildPopulationCensusCard;
    LookupPageId = WildPopulationCensusCard;

    fields
    {
        field(1; CensusNo.; Code[20])
        {
            Caption = 'Census No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique census number for this field population survey.';
        }
        field(2; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            NotBlank = true;
            ToolTip = 'Specifies the species being surveyed.';
        }
        field(3; TerritoryCode; Code[20])
        {
            Caption = 'Territory Code';
            TableRelation = "Warden Territory".Code;
            ToolTip = 'Specifies the Warden territory in which the survey was conducted.';
        }
        field(10; SurveyDate; Date)
        {
            Caption = 'Survey Date';
            NotBlank = true;
            ToolTip = 'Specifies the date on which the field survey was conducted.';
        }
        field(11; Methodology; Text[100])
        {
            Caption = 'Methodology';
            ToolTip = 'Specifies the survey methodology used (e.g., transect counts, camera traps, mark-recapture).';
        }
        field(20; ObserverWardenNo.; Code[20])
        {
            Caption = 'Observer Warden No.';
            ToolTip = 'Specifies the guild member code of the warden who conducted the survey.';
        }
        field(21; ObserverWardenName; Text[100])
        {
            Caption = 'Observer Warden Name';
            ToolTip = 'Specifies the name of the warden who conducted the survey.';
        }
        field(30; PopulationEstimate; Integer)
        {
            Caption = 'Population Estimate';
            MinValue = 0;
            ToolTip = 'Specifies the estimated wild population count from this survey.';
        }
        field(31; ConfidenceRating; Decimal)
        {
            Caption = 'Confidence Rating (%)';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the statistical confidence rating for the population estimate (0-100%).';
        }
        field(32; MarginOfError; Integer)
        {
            Caption = 'Margin of Error';
            MinValue = 0;
            ToolTip = 'Specifies the margin of error on the population estimate (± individuals).';
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about survey conditions, anomalies, or follow-up requirements.';
        }
        field(50; No.ofObservations; Integer)
        {
            Caption = 'No. of Observations';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Census Observation Line" where("Census No." = field("Census No.")));
            ToolTip = 'Specifies the number of individual sighting entries for this census.';
        }
    }

    keys
    {
        key(PK; CensusNo.)
        {
            Clustered = true;
        }
        key(SpeciesDateKey; SpeciesCode, SurveyDate)
        {
        }
        key(TerritoryKey; TerritoryCode, SurveyDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CensusNo., SpeciesCode, SurveyDate, PopulationEstimate)
        {
        }
        fieldgroup(Brick; CensusNo., SpeciesCode, TerritoryCode, SurveyDate, PopulationEstimate)
        {
        }
    }
}
