namespace Nubimancy.SportsBroadcasting.Communication;

enum 55004 "Broadcast Recipient Type"
{
    Extensible = true;
    Caption = 'Broadcast Recipient Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; City)
    {
        Caption = 'City';
    }
    value(2; "Tavern Hub")
    {
        Caption = 'Tavern Hub';
    }
    value(3; "Specific Contact")
    {
        Caption = 'Specific Contact';
    }
    value(4; "All Cities")
    {
        Caption = 'All Cities';
    }
    value(5; "All Taverns")
    {
        Caption = 'All Taverns';
    }
}
