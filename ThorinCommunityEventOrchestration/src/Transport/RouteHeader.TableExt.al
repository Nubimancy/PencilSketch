namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.Supply.Route;

/// <summary>
/// Extends NimbusSupply's RouteHeader with community event logistics fields.
/// EventCode ties the route to a specific event supply contract; SharedConvoyEnabled
/// and CrossGuildCoordinated flag routes participating in multi-guild convoy arrangements;
/// CollaboratingGuildCode identifies the partner guild on cross-guild routes.
/// </summary>
tableextension 64040 ThorinEventRouteHeader extends RouteHeader
{
    fields
    {
        field(64040; EventCode; Code[20])
        {
            Caption = 'Event Code';
            DataClassification = CustomerContent;
        }
        field(64041; SharedConvoyEnabled; Boolean)
        {
            Caption = 'Shared Convoy Enabled';
            DataClassification = CustomerContent;
        }
        field(64042; CrossGuildCoordinated; Boolean)
        {
            Caption = 'Cross-Guild Coordinated';
            DataClassification = CustomerContent;
        }
        field(64043; CollaboratingGuildCode; Code[20])
        {
            Caption = 'Collaborating Guild Code';
            DataClassification = CustomerContent;
        }
    }
}
