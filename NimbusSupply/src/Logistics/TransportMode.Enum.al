namespace Nubimancy.Supply.Logistics;

/// <summary>
/// Defines transportation modes for shipments.
/// </summary>
enum 81002 TransportMode
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Land)
    {
        Caption = 'Land';
    }
    value(2; Sea)
    {
        Caption = 'Sea';
    }
    value(3; Portal)
    {
        Caption = 'Portal';
    }
}
