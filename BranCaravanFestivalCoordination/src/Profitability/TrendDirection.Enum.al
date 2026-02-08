namespace Nubimancy.CaravanFestival.Profitability;

/// <summary>
/// Indicates the profitability trend direction over a rolling time window.
/// Used to track whether route profitability is improving, stable, or declining.
/// </summary>
enum 52005 "Trend Direction"
{
    Extensible = true;
    Caption = 'Trend Direction';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Improving)
    {
        Caption = 'Improving';
    }
    value(2; Stable)
    {
        Caption = 'Stable';
    }
    value(3; Declining)
    {
        Caption = 'Declining';
    }
}
