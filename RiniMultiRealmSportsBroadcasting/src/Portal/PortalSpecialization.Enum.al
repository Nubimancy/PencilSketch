namespace Nubimancy.SportsBroadcasting.Portal;

enum 55020 PortalSpecialization
{
    Extensible = true;
    Caption = 'Portal Specialization';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; ShortDistance)
    {
        Caption = 'Short Distance';
    }
    value(2; LongDistance)
    {
        Caption = 'Long Distance';
    }
    value(3; MountainTerrain)
    {
        Caption = 'Mountain Terrain';
    }
    value(4; MassTransport)
    {
        Caption = 'Mass Transport';
    }
    value(5; PrecisionTargeting)
    {
        Caption = 'Precision Targeting';
    }
}
