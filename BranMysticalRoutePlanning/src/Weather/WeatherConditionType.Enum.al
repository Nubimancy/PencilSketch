namespace Nubimancy.MysticalRoute.Weather;

/// <summary>
/// Classifies the type of weather condition recorded in a WeatherObservation.
/// Used to drive hazard severity assessment and route adjustment logic.
/// </summary>
enum 50017 WeatherConditionType
{
    Extensible = true;

    value(0; Clear)
    {
        Caption = 'Clear';
    }
    value(1; Rain)
    {
        Caption = 'Rain';
    }
    value(2; Storm)
    {
        Caption = 'Storm';
    }
    value(3; MagicalDisruption)
    {
        Caption = 'Magical Disruption';
    }
    value(4; ExtremeCold)
    {
        Caption = 'Extreme Cold';
    }
    value(5; ArcaneWinds)
    {
        Caption = 'Arcane Winds';
    }
    value(6; Fog)
    {
        Caption = 'Fog';
    }
}
