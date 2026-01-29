namespace Nubimancy.CreatureCare.Species;

enum 56001 "Health Status"
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Healthy')
    {
        Caption = 'Healthy';
    }
    value(2; 'Minor Issue')
    {
        Caption = 'Minor Issue';
    }
    value(3; 'Under Treatment')
    {
        Caption = 'Under Treatment';
    }
    value(4; 'Critical')
    {
        Caption = 'Critical';
    }
    value(5; 'Recovering')
    {
        Caption = 'Recovering';
    }
    value(6; 'Palliative')
    {
        Caption = 'Palliative';
    }
}
