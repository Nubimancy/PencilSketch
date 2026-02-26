namespace Nubimancy.MultiPlanar.Quality;

using Nubimancy.Manufacturing.Quality;

/// <summary>
/// Extends QualityCheckpoint with dimensional stability and temporal acceleration fields
/// required for multiplanar work center quality control.
/// </summary>
tableextension 59040 DelyraQualityCheckpoint extends QualityCheckpoint
{
    fields
    {
        field(59040; DimensionalStabilityRequired; Boolean)
        {
            Caption = 'Dimensional Stability Required';
            ToolTip = 'Specifies whether dimensional stability verification is required for this quality checkpoint.';
            DataClassification = CustomerContent;
        }
        field(59041; TemporalAccelerationFactor; Decimal)
        {
            Caption = 'Temporal Acceleration Factor';
            ToolTip = 'Specifies the temporal acceleration factor applied during this quality checkpoint.';
            DataClassification = CustomerContent;
            MinValue = 1;
        }
        field(59042; PlanarAnchorCode; Code[20])
        {
            Caption = 'Planar Anchor Code';
            ToolTip = 'Specifies the planar anchor used to stabilize the dimensional work center during this checkpoint.';
            DataClassification = CustomerContent;
        }
    }
}
