namespace Nubimancy.Supply.Logistics;

/// <summary>
/// Defines types of locations in the supply chain network.
/// </summary>
enum 81001 LocationType
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; DistributionCenter)
    {
        Caption = 'Distribution Center';
    }
    value(2; RegionalHub)
    {
        Caption = 'Regional Hub';
    }
    value(3; MeetupPoint)
    {
        Caption = 'Meetup Point';
    }
    value(4; SharedFacility)
    {
        Caption = 'Shared Facility';
    }
    value(5; InTransit)
    {
        Caption = 'In Transit';
    }
}
