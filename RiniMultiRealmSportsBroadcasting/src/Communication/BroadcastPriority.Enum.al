namespace Nubimancy.SportsBroadcasting.Communication;

enum 55001 "Broadcast Priority"
{
    Extensible = true;
    Caption = 'Broadcast Priority';

    value(0; Normal)
    {
        Caption = 'Normal';
    }
    value(1; High)
    {
        Caption = 'High';
    }
    value(2; Urgent)
    {
        Caption = 'Urgent';
    }
    value(3; Emergency)
    {
        Caption = 'Emergency';
    }
}
