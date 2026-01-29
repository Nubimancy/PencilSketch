namespace Nubimancy.CoreFoundation.Geographic;

enum 80002 "Guild Type"
{
    Extensible = true;
    Caption = 'Guild Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Professional)
    {
        Caption = 'Professional';
    }
    value(2; Craft)
    {
        Caption = 'Craft';
    }
    value(3; Service)
    {
        Caption = 'Service';
    }
    value(4; Military)
    {
        Caption = 'Military';
    }
}
