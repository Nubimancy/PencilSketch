namespace Nubimancy.MultiHabitat.Warden;

/// <summary>
/// FactBox page providing a read-only summary of a WardenTerritory record.
/// Embedded on related document cards (e.g., WildPopulationCensusCard, EcologicalSurveyCard)
/// to display geographic and operational context for the territory without navigating away.
/// </summary>
page 58026 "Warden Territory FactBox"
{
    Caption = 'Warden Territory';
    PageType = CardPart;
    SourceTable = "Warden Territory";
    ApplicationArea = 'Nubimancy-Conservation';
    Editable = false;

    layout
    {
        area(Content)
        {
            field(Code; Rec."Code")
            {
                ApplicationArea = 'Nubimancy-Conservation';
                Caption = 'Territory Code';
                ToolTip = 'Specifies the unique territory code.';
            }
            field(Name; Rec.Name)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies the territory name.';
            }
            field(RegionCode; Rec.RegionCode)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies the geographic region code.';
            }
            field(TerrainType; Rec.TerrainType)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies the dominant terrain type.';
            }
            field(ClimateZone; Rec.ClimateZone)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies the climate zone of this territory.';
            }
            field(RiskLevel; Rec.RiskLevel)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies the operational risk level.';
            }
            field(ActiveWardens; Rec.ActiveWardens)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies the number of active wardens in this territory.';
            }
            field(ActiveMissions; Rec.ActiveMissions)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies the number of active missions in this territory.';
            }
            field(SeasonalAvailability; Rec.SeasonalAvailability)
            {
                ApplicationArea = 'Nubimancy-Conservation';
                ToolTip = 'Specifies seasonal creature availability patterns.';
            }
        }
    }
}
