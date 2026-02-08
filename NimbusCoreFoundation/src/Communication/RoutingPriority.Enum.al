namespace Nubimancy.CoreFoundation.Communication;

enum 80099 RoutingPriority
{
    Extensible = true;
    Caption = 'Routing Priority';

    value(0; Reliability)
    {
        Caption = 'Reliability';
    }
    value(1; Speed)
    {
        Caption = 'Speed';
    }
    value(2; Cost)
    {
        Caption = 'Cost';
    }
}
