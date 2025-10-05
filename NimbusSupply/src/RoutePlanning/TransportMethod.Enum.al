namespace Nimbus.Supply.RoutePlanning;

/// <summary>
/// Transport Method - methods of transportation between cities
/// </summary>
enum 81001 TransportMethod
{
    Extensible = true;

    value(0; Land)
    {
        Caption = 'Land (Caravan/Wagon)';
    }
    value(1; Sea)
    {
        Caption = 'Sea (Ship/Vessel)';
    }
    value(2; Portal)
    {
        Caption = 'Portal Gateway';
    }
    value(3; Air)
    {
        Caption = 'Air (Flying Mount/Airship)';
    }
    value(4; Underground)
    {
        Caption = 'Underground (Tunnel/Rail)';
    }
    value(5; Magical)
    {
        Caption = 'Magical (Teleport/Dimensional)';
    }
}
