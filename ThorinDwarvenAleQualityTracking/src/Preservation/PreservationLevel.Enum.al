namespace Nubimancy.AleQuality.Preservation;

enum 62003 "Preservation Level"
{
    Extensible = true;
    Caption = 'Preservation Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Full)
    {
        Caption = 'Full';
    }
    value(2; Good)
    {
        Caption = 'Good';
    }
    value(3; Adequate)
    {
        Caption = 'Adequate';
    }
    value(4; Low)
    {
        Caption = 'Low';
    }
    value(5; Critical)
    {
        Caption = 'Critical';
    }
    value(6; Failed)
    {
        Caption = 'Failed';
    }
}
