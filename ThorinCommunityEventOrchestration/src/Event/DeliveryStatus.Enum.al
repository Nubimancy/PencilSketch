namespace Nubimancy.CommunityEvent.Event;

enum 64021 "Delivery Status"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Planned)
    {
        Caption = 'Planned';
    }
    value(2; InTransit)
    {
        Caption = 'In Transit';
    }
    value(3; Delivered)
    {
        Caption = 'Delivered';
    }
    value(4; Returned)
    {
        Caption = 'Returned';
    }
}
