namespace Nubimancy.CaravanFestival.MarketAnalysis;

enum 52002 "Compliance Status"
{
    Extensible = true;
    Caption = 'Compliance Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; Compliant)
    {
        Caption = 'Compliant';
    }
    value(3; Failed)
    {
        Caption = 'Failed';
    }
    value(4; Blocked)
    {
        Caption = 'Blocked';
    }
}
