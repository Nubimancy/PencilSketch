namespace Nubimancy.TavernNetwork.TavernProfile;

enum 63004 "Feedback Type"
{
    Extensible = true;
    Caption = 'Feedback Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Quality)
    {
        Caption = 'Quality';
    }
    value(2; Delivery)
    {
        Caption = 'Delivery';
    }
    value(3; Selection)
    {
        Caption = 'Selection';
    }
    value(4; Service)
    {
        Caption = 'Service';
    }
    value(5; General)
    {
        Caption = 'General';
    }
}
