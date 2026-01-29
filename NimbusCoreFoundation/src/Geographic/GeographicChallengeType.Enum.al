namespace Nubimancy.CoreFoundation.Geographic;

enum 80005 "Geographic Challenge Type"
{
    Extensible = true;
    Caption = 'Geographic Challenge Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Floating)
    {
        Caption = 'Floating';
    }
    value(2; Underground)
    {
        Caption = 'Underground';
    }
    value(3; Volcanic)
    {
        Caption = 'Volcanic';
    }
    value(4; Desert)
    {
        Caption = 'Desert';
    }
    value(5; Mountain)
    {
        Caption = 'Mountain';
    }
    value(6; Swamp)
    {
        Caption = 'Swamp';
    }
    value(7; Coastal)
    {
        Caption = 'Coastal';
    }
}
