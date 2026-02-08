namespace Nubimancy.SportsBroadcasting.Communication;

enum 55004 BroadcastRecipientType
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
    value(2; TavernHub)
    {
        Caption = 'Tavern Hub';
    }
    value(3; SpecificContact)
    {
        Caption = 'Specific Contact';
    }
    value(4; AllCities)
    {
        Caption = 'All Cities';
    }
    value(5; AllTaverns)
    {
        Caption = 'All Taverns';
    }
}
