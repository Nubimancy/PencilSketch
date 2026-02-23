namespace Nubimancy.MultiHabitat.Conservation;

using Nubimancy.MultiHabitat.Warden;

/// <summary>
/// Card page for managing a single wild population census record. Displays the
/// survey header alongside individual observation lines and a WardenTerritory FactBox
/// providing geographic context for the surveyed area.
/// </summary>
page 58025 WildPopulationCensusCard
{
    Caption = 'Wild Population Census';
    PageType = Document;
    SourceTable = "Wild Population Census";
    ApplicationArea = 'Nubimancy-Conservation';
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(CensusNo; Rec.CensusNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the unique census number.';
                }
                field(SpeciesCode; Rec.SpeciesCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the species being surveyed.';
                }
                field(TerritoryCode; Rec.TerritoryCode)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the Warden territory in which the survey was conducted.';
                }
                field(SurveyDate; Rec.SurveyDate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the date the field survey was conducted.';
                }
                field(Methodology; Rec.Methodology)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the survey methodology used.';
                }
            }
            group(Observer)
            {
                Caption = 'Observer';
                field(ObserverWardenNo; Rec.ObserverWardenNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the guild member code of the warden who conducted the survey.';
                }
                field(ObserverWardenName; Rec.ObserverWardenName)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the name of the observing warden.';
                }
            }
            group(Estimates)
            {
                Caption = 'Population Estimate';
                field(PopulationEstimate; Rec.PopulationEstimate)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the estimated wild population count.';
                }
                field(ConfidenceRating; Rec.ConfidenceRating)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the statistical confidence rating for the estimate.';
                }
                field(MarginOfError; Rec.MarginOfError)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the margin of error on the population estimate.';
                }
                field(NoofObservations; Rec."No. of Observations")
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the number of individual observation entries for this census.';
                }
            }
            group(Notes)
            {
                Caption = 'Notes';
                field(NotesField; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    MultiLine = true;
                    ToolTip = 'Specifies additional notes about survey conditions or follow-up requirements.';
                }
            }
            part(ObservationLines; "Census Observation Subpage")
            {
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = "Census No." = field(CensusNo.);
                Caption = 'Observation Lines';
            }
        }
        area(FactBoxes)
        {
            part(TerritoryInfo; "Warden Territory FactBox")
            {
                ApplicationArea = 'Nubimancy-Conservation';
                SubPageLink = "Code" = field(TerritoryCode);
                Caption = 'Warden Territory';
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
    }
}
