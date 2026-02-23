namespace Nubimancy.Tournament.Exhibition;

enum 53052 ExhibitionStatus
{
    Extensible = true;
    Caption = 'Exhibition Status';

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; Confirmed)
    {
        Caption = 'Confirmed';
    }
    value(2; InProgress)
    {
        Caption = 'In Progress';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
    value(4; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
