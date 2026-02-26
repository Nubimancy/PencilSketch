namespace Nubimancy.MultiPlanar.Quality;

using Nubimancy.Manufacturing.Quality;

/// <summary>
/// Extends QualityCheckType with dimensional and temporal check types
/// specific to multiplanar work center quality validation.
/// </summary>
enumextension 59030 DelyraQualityCheckTypes extends QualityCheckType
{
    /// <summary>
    /// Validates the temporal stability of materials and products processed
    /// through pocket dimension work centers.
    /// </summary>
    value(59030; TemporalStabilityTest)
    {
        Caption = 'Temporal Stability Test';
    }
    /// <summary>
    /// Verifies dimensional resonance between the work center plane
    /// and the target delivery dimension.
    /// </summary>
    value(59031; DimensionalResonanceCheck)
    {
        Caption = 'Dimensional Resonance Check';
    }
    /// <summary>
    /// Confirms that planar alignment is within acceptable tolerances
    /// for dimensional transit and delivery.
    /// </summary>
    value(59032; PlanarAlignmentVerify)
    {
        Caption = 'Planar Alignment Verify';
    }
}
