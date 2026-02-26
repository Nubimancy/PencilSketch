namespace Nubimancy.MultiHabitat.Conservation;

using Nubimancy.Exhibition.Project;

/// <summary>
/// Extends ConservationContext with habitat density and wildfire risk fields.
/// Adds creature density score, biodiversity index, and wildfire risk level
/// so that conservation project contexts carry the ecological metrics required for
/// multi-habitat impact assessments and wildlife rescue prioritisation.
/// </summary>
tableextension 58043 WeltinaConservationContext extends ConservationContext
{
    fields
    {
        field(58043; CreatureDensityScore; Decimal)
        {
            Caption = 'Creature Density Score';
            ToolTip = 'Specifies the measured creature density score for this conservation context area.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(58044; BiodiversityIndex; Decimal)
        {
            Caption = 'Biodiversity Index';
            ToolTip = 'Specifies the biodiversity index value calculated for this conservation context area.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(58045; WildfireRiskLevel; Option)
        {
            Caption = 'Wildfire Risk Level';
            ToolTip = 'Specifies the assessed wildfire risk level for this conservation context area.';
            OptionMembers = Low,Moderate,High,Critical;
            OptionCaption = 'Low,Moderate,High,Critical';
            DataClassification = CustomerContent;
        }
    }
}
