namespace Nubimancy.AleQuality.Quality;

enum 62002 "Quality Grade"
{
    Extensible = true;
    Caption = 'Quality Grade';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Premium)
    {
        Caption = 'Premium';
    }
    value(2; Standard)
    {
        Caption = 'Standard';
    }
    value(3; Acceptable)
    {
        Caption = 'Acceptable';
    }
    value(4; BelowStandard)
    {
        Caption = 'Below Standard';
    }
    value(5; Rejected)
    {
        Caption = 'Rejected';
    }
}
