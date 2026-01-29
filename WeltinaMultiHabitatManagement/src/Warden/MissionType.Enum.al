namespace Nubimancy.MultiHabitat.Warden;

enum 58002 "Mission Type"
{
    Extensible = true;
    Caption = 'Mission Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Collection)
    {
        Caption = 'Collection';
    }
    value(2; Relocation)
    {
        Caption = 'Relocation';
    }
    value(3; Survey)
    {
        Caption = 'Survey';
    }
    value(4; EmergencyResponse)
    {
        Caption = 'Emergency Response';
    }
    value(5; Research)
    {
        Caption = 'Research';
    }
}
