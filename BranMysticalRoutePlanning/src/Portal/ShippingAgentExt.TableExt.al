namespace Nubimancy.MysticalRoute.Portal;

/// <summary>
/// Extends the Shipping Agent table with portal service indicator and dimensional capability.
/// </summary>
tableextension 50001 ShippingAgentExt extends "Shipping Agent"
{
    fields
    {
        field(50000; PortalServiceCode; Code[20])
        {
            Caption = 'Portal Service Code';
            ToolTip = 'Specifies the portal service associated with this shipping agent.';
            DataClassification = CustomerContent;
            TableRelation = "Portal Service".Code;
        }
        field(50001; DimensionalCapability; Boolean)
        {
            Caption = 'Dimensional Capability';
            ToolTip = 'Specifies whether this shipping agent can transport across dimensions.';
            DataClassification = CustomerContent;
        }
        field(50002; PortalPriority; Integer)
        {
            Caption = 'Portal Priority';
            ToolTip = 'Specifies the priority order for portal routing (lower = higher priority).';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
    }
}
