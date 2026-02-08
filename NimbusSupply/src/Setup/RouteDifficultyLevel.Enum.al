namespace Nubimancy.Supply.Setup;

/// <summary>
/// Defines difficulty levels for supply routes affecting cost and speed.
/// </summary>
enum 81000 RouteDifficultyLevel
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Easy)
    {
        Caption = 'Easy';
    }
    value(2; Moderate)
    {
        Caption = 'Moderate';
    }
    value(3; Difficult)
    {
        Caption = 'Difficult';
    }
    value(4; Hazardous)
    {
        Caption = 'Hazardous';
    }
    value(5; Extreme)
    {
        Caption = 'Extreme';
    }
}
