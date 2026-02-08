namespace Nubimancy.Exhibition.Event;

enum 82010 ExhibitionEventType
{
    Extensible = true;
    Caption = 'Exhibition Event Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Tournament)
    {
        Caption = 'Tournament';
    }
    value(2; Exhibition)
    {
        Caption = 'Exhibition';
    }
    value(3; Educational)
    {
        Caption = 'Educational';
    }
    value(4; Conservation)
    {
        Caption = 'Conservation';
    }
    value(5; Auction)
    {
        Caption = 'Auction';
    }
}
