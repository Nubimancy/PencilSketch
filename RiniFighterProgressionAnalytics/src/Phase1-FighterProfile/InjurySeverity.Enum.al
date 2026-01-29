namespace Nubimancy.FighterProgression.FighterProfile;

enum 54001 "Injury Severity"
{
    Extensible = true;
    Caption = 'Injury Severity';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Minor)
    {
        Caption = 'Minor';
    }
    value(2; Moderate)
    {
        Caption = 'Moderate';
    }
    value(3; Serious)
    {
        Caption = 'Serious';
    }
    value(4; Critical)
    {
        Caption = 'Critical';
    }
}
