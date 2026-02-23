namespace Nubimancy.MultiHabitat.Conservation;

/// <summary>
/// Subpage for displaying individual sighting entries within a WildPopulationCensusCard.
/// Embedded as a part on the census card to allow entry and review of observation lines.
/// </summary>
page 58012 "Census Observation Subpage"
{
    Caption = 'Observation Lines';
    PageType = ListPart;
    SourceTable = "Census Observation Line";
    ApplicationArea = 'Nubimancy-Conservation';

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(LineNo; Rec.LineNo.)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the line number of this observation.';
                }
                field(ObservationTime; Rec.ObservationTime)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the time of day for this sighting.';
                }
                field(Count; Rec.Count)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the number of individuals observed.';
                }
                field(LocationDescription; Rec.LocationDescription)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the observation location description.';
                }
                field(AgeGroup; Rec.AgeGroup)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the estimated age group of the observed individuals.';
                }
                field(Sex; Rec.Sex)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the sex of the observed individuals.';
                }
                field(SupportingEvidence; Rec.SupportingEvidence)
                {
                    ApplicationArea = 'Nubimancy-Conservation';
                    ToolTip = 'Specifies the evidence supporting this observation.';
                }
            }
        }
    }
}
