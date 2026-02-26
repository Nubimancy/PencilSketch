namespace Nubimancy.MultiHabitat.Conservation;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends ProjectStatus with Weltina's conservation project lifecycle values.
/// Adds ConservationImpactAssessment and WildlifeRescueActive so that conservation
/// projects in NimbusExhibition can be tracked through Weltina-specific active phases.
/// </summary>
enumextension 58002 WeltinaProjectStatus extends ProjectStatus
{
    /// <summary>
    /// Project is in the conservation impact assessment phase, evaluating ecological effects.
    /// </summary>
    value(58002; ConservationImpactAssessment)
    {
        Caption = 'Conservation Impact Assessment';
    }
    /// <summary>
    /// Project has an active wildlife rescue operation in progress.
    /// </summary>
    value(58003; WildlifeRescueActive)
    {
        Caption = 'Wildlife Rescue Active';
    }
}
