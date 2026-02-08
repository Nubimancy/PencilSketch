namespace Nubimancy.CaravanFestival.Opportunity;

/// <summary>
/// Relative price positioning of competitors compared to market average.
/// Used in competitive intelligence analysis to understand competitor pricing strategies.
/// </summary>
enum 52006 "Competitor Price Level"
{
    Extensible = true;
    Caption = 'Competitor Price Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Below Average")
    {
        Caption = 'Below Average';
    }
    value(2; Average)
    {
        Caption = 'Average';
    }
    value(3; "Above Average")
    {
        Caption = 'Above Average';
    }
    value(4; Premium)
    {
        Caption = 'Premium';
    }
}
