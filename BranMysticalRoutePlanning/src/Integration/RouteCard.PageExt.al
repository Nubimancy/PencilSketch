namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.Supply.Route;
using Nubimancy.MysticalRoute.Migration;
using Nubimancy.MysticalRoute.Weather;

/// <summary>
/// Extends NimbusSupply's RouteCard with two Bran-specific FactBox parts:
///
/// CreatureMigrationAlerts — shows unacknowledged CreatureMigrationAlert records
/// for this route. Populated automatically when WeltinaMultiHabitatManagement fires
/// OnCreatureMigrationUpdated and MigrationAlertSubscriber creates the alert records.
///
/// WeatherObservations — shows unresolved WeatherObservation records for route segments
/// belonging to this route, giving dispatchers an at-a-glance hazard view.
/// </summary>
pageextension 50042 "RouteCardBranExt" extends RouteCard
{
    layout
    {
        addlast(FactBoxes)
        {
            part(CreatureMigrationAlerts; CreatureMigrationAlertList)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                Caption = 'Migration Alerts';
                SubPageLink = RouteCode = field(Code), Acknowledged = const(false);
            }
            part(WeatherObservations; WeatherObservationFactBox)
            {
                ApplicationArea = 'Nubimancy-Logistics';
                Caption = 'Weather Hazards';
                SubPageLink = RouteSegmentRouteCode = field(Code), Resolved = const(false);
            }
        }
    }
}
