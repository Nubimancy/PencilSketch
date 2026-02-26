namespace Nubimancy.EnchantRefresh.CoreModel;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Extends CustomOrder with enchantment refresh fields for tracking refresh
/// requirements, complexity tier, and temporal stability on custom orders
/// handled by Delyra's Enchantment Refresh Services.
/// </summary>
tableextension 60043 DelyraEnchantmentCustomOrder extends CustomOrder
{
    fields
    {
        field(60043; EnchantmentRefreshRequired; Boolean)
        {
            Caption = 'Enchantment Refresh Required';
            ToolTip = 'Specifies whether an enchantment refresh is required as part of fulfilling this custom order.';
            DataClassification = CustomerContent;
        }
        field(60044; RefreshComplexityTier; Integer)
        {
            Caption = 'Refresh Complexity Tier';
            ToolTip = 'Specifies the complexity tier (1–4) of the enchantment refresh required for this order.';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 4;
        }
        field(60045; TemporalStabilityVerified; Boolean)
        {
            Caption = 'Temporal Stability Verified';
            ToolTip = 'Specifies whether temporal stability has been verified for this enchantment refresh order.';
            DataClassification = CustomerContent;
        }
    }
}
