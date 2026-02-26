namespace Nubimancy.MultiPlanar.Scheduling;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Extends CustomOrderSpecification with dimensional plane and temporal anchor fields
/// required for scheduling custom orders across multiplanar work centers.
/// </summary>
tableextension 59043 DelyraCustomOrderSpec extends CustomOrderSpecification
{
    fields
    {
        field(59043; DimensionalPlaneRequirement; Code[20])
        {
            Caption = 'Dimensional Plane Requirement';
            ToolTip = 'Specifies the dimensional plane in which this specification must be fulfilled.';
            DataClassification = CustomerContent;
        }
        field(59044; TemporalAnchorCode; Code[20])
        {
            Caption = 'Temporal Anchor Code';
            ToolTip = 'Specifies the temporal anchor code used to synchronize this specification with the correct time stream.';
            DataClassification = CustomerContent;
        }
        field(59045; TimeStreamSyncRequired; Boolean)
        {
            Caption = 'Time Stream Sync Required';
            ToolTip = 'Specifies whether time stream synchronization is required before fulfilling this specification.';
            DataClassification = CustomerContent;
        }
    }
}
