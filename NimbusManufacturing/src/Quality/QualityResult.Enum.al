namespace Nubimancy.Manufacturing.Quality;

enum 83001 "Quality Result"
{
    Caption = 'Quality Result';
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pass)
    {
        Caption = 'Pass';
    }
    value(2; Fail)
    {
        Caption = 'Fail';
    }
    value(3; ConditionalPass)
    {
        Caption = 'Conditional Pass';
    }
    value(4; Retest)
    {
        Caption = 'Retest';
    }
}
