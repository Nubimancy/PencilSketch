namespace Nubimancy.PortalShop.Gateway;

using Nubimancy.Manufacturing.CustomOrder;

/// <summary>
/// Extends CustomOrder with portal delivery and cross-location pickup fields
/// for custom orders fulfilled through Delyra's portal shop network.
/// </summary>
tableextension 61043 DelyraPortalCustomOrder extends CustomOrder
{
    fields
    {
        field(61043; PortalDeliveryAvailable; Boolean)
        {
            Caption = 'Portal Delivery Available';
            ToolTip = 'Specifies whether portal delivery is available for this custom order.';
            DataClassification = CustomerContent;
        }
        field(61044; CrossLocationPickupEnabled; Boolean)
        {
            Caption = 'Cross-Location Pickup Enabled';
            ToolTip = 'Specifies whether the customer may collect this order from any portal-connected shop location.';
            DataClassification = CustomerContent;
        }
        field(61045; PreferredPickupPortalCode; Code[20])
        {
            Caption = 'Preferred Pickup Portal Code';
            ToolTip = 'Specifies the preferred portal gateway code at which the customer wishes to collect this order.';
            DataClassification = CustomerContent;
        }
    }
}
