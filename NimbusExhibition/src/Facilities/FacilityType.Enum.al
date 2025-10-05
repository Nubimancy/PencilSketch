namespace Nimbus.Exhibition.Facilities;

/// <summary>
/// Facility Type - types of event facilities
/// </summary>
enum 82002 FacilityType
{
    Extensible = true;

    value(0; Arena)
    {
        Caption = 'Arena';
    }
    value(1; Stadium)
    {
        Caption = 'Stadium';
    }
    value(2; Classroom)
    {
        Caption = 'Classroom';
    }
    value(3; Laboratory)
    {
        Caption = 'Laboratory';
    }
    value(4; Enclosure)
    {
        Caption = 'Enclosure';
    }
    value(5; Habitat)
    {
        Caption = 'Habitat';
    }
    value(6; Theater)
    {
        Caption = 'Theater';
    }
    value(7; Workshop)
    {
        Caption = 'Workshop';
    }
}
