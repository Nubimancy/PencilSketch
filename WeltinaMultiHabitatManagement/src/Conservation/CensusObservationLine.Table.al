namespace Nubimancy.MultiHabitat.Conservation;

/// <summary>
/// Stores individual sighting entries within a WildPopulationCensus record.
/// Each line captures a specific observation event supporting the population estimate.
/// </summary>
table 58012 CensusObservationLine
{
    Caption = 'Census Observation Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CensusNo.; Code[20])
        {
            Caption = 'Census No.';
            NotBlank = true;
            TableRelation = "Wild Population Census".CensusNo.;
            ToolTip = 'Specifies the census record this observation line belongs to.';
        }
        field(2; LineNo.; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
            ToolTip = 'Specifies the line number of this observation within the census.';
        }
        field(10; ObservationTime; Time)
        {
            Caption = 'Observation Time';
            ToolTip = 'Specifies the time of day at which the sighting was recorded.';
        }
        field(11; Count; Integer)
        {
            Caption = 'Count';
            MinValue = 0;
            ToolTip = 'Specifies the number of individuals observed in this sighting.';
        }
        field(20; LocationDescription; Text[100])
        {
            Caption = 'Location Description';
            ToolTip = 'Specifies a description of the observation location within the territory (e.g., grid reference, landmark).';
        }
        field(30; SupportingEvidence; Text[250])
        {
            Caption = 'Supporting Evidence';
            ToolTip = 'Specifies the evidence type supporting this observation (e.g., direct sighting, tracks, camera trap image, audio recording).';
        }
        field(40; AgeGroup; Text[50])
        {
            Caption = 'Age Group';
            ToolTip = 'Specifies the estimated age group of the observed individuals (e.g., juvenile, sub-adult, adult).';
        }
        field(41; Sex; Text[20])
        {
            Caption = 'Sex';
            ToolTip = 'Specifies the sex of the observed individuals where distinguishable (e.g., mixed, male, female).';
        }
    }

    keys
    {
        key(PK; CensusNo., LineNo.)
        {
            Clustered = true;
        }
        key(CensusKey; CensusNo.)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CensusNo., LineNo., Count, LocationDescription)
        {
        }
    }
}
