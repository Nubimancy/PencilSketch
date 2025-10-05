namespace Nimbus.Exhibition.Events;

/// <summary>
/// Event Type - types of events and programs
/// </summary>
enum 82001 EventType
{
    Extensible = true;

    value(0; Tournament)
    {
        Caption = 'Tournament';
    }
    value(1; Competition)
    {
        Caption = 'Competition';
    }
    value(2; EducationalProgram)
    {
        Caption = 'Educational Program';
    }
    value(3; Workshop)
    {
        Caption = 'Workshop';
    }
    value(4; Exhibition)
    {
        Caption = 'Exhibition';
    }
    value(5; Training)
    {
        Caption = 'Training';
    }
    value(6; Lecture)
    {
        Caption = 'Lecture';
    }
    value(7; FieldTrip)
    {
        Caption = 'Field Trip';
    }
}
