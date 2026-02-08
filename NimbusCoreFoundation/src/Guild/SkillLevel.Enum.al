namespace Nubimancy.CoreFoundation.Guild;

enum 80009 "Skill Level"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Apprentice)
    {
        Caption = 'Apprentice';
    }
    value(2; Journeyman)
    {
        Caption = 'Journeyman';
    }
    value(3; Master)
    {
        Caption = 'Master';
    }
    value(4; Grandmaster)
    {
        Caption = 'Grandmaster';
    }
}
