namespace Nubimancy.FighterProgression.SecurityConsulting;

enum 54024 EventThreatLevel
{
    Extensible = true;
    Caption = 'Event Threat Level';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Routine)
    {
        Caption = 'Routine';
    }
    value(2; Elevated)
    {
        Caption = 'Elevated';
    }
    value(3; High)
    {
        Caption = 'High';
    }
    value(4; Critical)
    {
        Caption = 'Critical';
    }
}
