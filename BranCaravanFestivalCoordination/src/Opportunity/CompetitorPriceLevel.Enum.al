namespace Nubimancy.CaravanFestival.Opportunity;

/// <summary>
/// Relative price positioning of competitors compared to market average.
/// Used in competitive intelligence analysis to understand competitor pricing strategies.
/// </summary>
enum 52006 CompetitorPriceLevel
{
    Extensible = true;
    Caption = 'Competitor Price Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; BelowAverage)
    {
        Caption = 'Below Average';
    }
    value(2; Average)
    {
        Caption = 'Average';
    }
    value(3; AboveAverage)
    {
        Caption = 'Above Average';
    }
    value(4; Premium)
    {
        Caption = 'Premium';
    }
}
