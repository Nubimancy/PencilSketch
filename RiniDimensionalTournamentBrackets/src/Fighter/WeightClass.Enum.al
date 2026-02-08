namespace Nubimancy.Tournament.Fighter;

/// <summary>
/// Defines the standard weight classes used in tournament competition.
/// Used in fighter registration, bracket management, and weight class restrictions.
/// </summary>
enum 53002 WeightClass
{
    Extensible = true;
    Caption = 'Weight Class';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Flyweight)
    {
        Caption = 'Flyweight';
    }
    value(2; Bantamweight)
    {
        Caption = 'Bantamweight';
    }
    value(3; Featherweight)
    {
        Caption = 'Featherweight';
    }
    value(4; Lightweight)
    {
        Caption = 'Lightweight';
    }
    value(5; Welterweight)
    {
        Caption = 'Welterweight';
    }
    value(6; Middleweight)
    {
        Caption = 'Middleweight';
    }
    value(7; LightHeavyweight)
    {
        Caption = 'Light Heavyweight';
    }
    value(8; Heavyweight)
    {
        Caption = 'Heavyweight';
    }
    value(9; SuperHeavyweight)
    {
        Caption = 'Super Heavyweight';
    }
}
