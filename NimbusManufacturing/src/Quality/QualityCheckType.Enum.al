namespace Nubimancy.Manufacturing.Quality;

enum 83030 QualityCheckType
{
    Extensible = true;
    Caption = 'Quality Check Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Visual)
    {
        Caption = 'Visual';
    }
    value(2; Measurement)
    {
        Caption = 'Measurement';
    }
    value(3; Functional)
    {
        Caption = 'Functional';
    }
    value(4; Magical)
    {
        Caption = 'Magical';
    }
}
