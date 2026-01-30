namespace Nubimancy.FighterProgression.FighterProfile;

enum 54000 "Career Stage"
{
    Extensible = true;
    Caption = 'Career Stage';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Prospect)
    {
        Caption = 'Prospect';
    }
    value(2; Active)
    {
        Caption = 'Active';
    }
    value(3; Veteran)
    {
        Caption = 'Veteran';
    }
    value(4; Transitioning)
    {
        Caption = 'Transitioning';
    }
    value(5; Retired)
    {
        Caption = 'Retired';
    }
}
