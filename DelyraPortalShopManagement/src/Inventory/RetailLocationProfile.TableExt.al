namespace Nubimancy.PortalShop.Inventory;

using Nubimancy.Manufacturing.Retail;

/// <summary>
/// Extends RetailLocationProfile with portal gateway and dimensional access fields
/// for portal-connected shop locations managed by Delyra's Portal Shop Management.
/// </summary>
tableextension 61040 DelyraRetailLocationProfile extends RetailLocationProfile
{
    fields
    {
        field(61040; PortalGatewayCode; Code[20])
        {
            Caption = 'Portal Gateway Code';
            ToolTip = 'Specifies the portal gateway code that provides dimensional access for this retail location.';
            DataClassification = CustomerContent;
        }
        field(61041; DimensionalAccessEnabled; Boolean)
        {
            Caption = 'Dimensional Access Enabled';
            ToolTip = 'Specifies whether dimensional portal access is enabled for this retail location.';
            DataClassification = CustomerContent;
        }
        field(61042; CrossLocationInventorySync; Boolean)
        {
            Caption = 'Cross-Location Inventory Sync';
            ToolTip = 'Specifies whether inventory synchronization across portal-connected locations is enabled for this retail location.';
            DataClassification = CustomerContent;
        }
    }
}
