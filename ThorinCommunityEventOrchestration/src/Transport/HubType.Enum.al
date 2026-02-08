namespace Nubimancy.CommunityEvent.Transport;

enum 64002 HubType
{
    Extensible = true;
    Caption = 'Hub Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Maritime)
    {
        Caption = 'Maritime';
    }
    value(2; Diplomatic)
    {
        Caption = 'Diplomatic';
    }
    value(3; Commercial)
    {
        Caption = 'Commercial';
    }
    value(4; Industrial)
    {
        Caption = 'Industrial';
    }
    value(5; Magical)
    {
        Caption = 'Magical';
    }
}
