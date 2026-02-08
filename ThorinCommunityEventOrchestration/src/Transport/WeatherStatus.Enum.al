namespace Nubimancy.CommunityEvent.Transport;

enum 64001 WeatherStatus
{
    Extensible = true;
    Caption = 'Weather Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Clear)
    {
        Caption = 'Clear';
    }
    value(2; Moderate)
    {
        Caption = 'Moderate';
    }
    value(3; Severe)
    {
        Caption = 'Severe';
    }
    value(4; Impassable)
    {
        Caption = 'Impassable';
    }
}
