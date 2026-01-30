namespace Nubimancy.TavernNetwork.TavernProfile;

enum 63001 "Caskwarden Rating"
{
    Extensible = true;
    Caption = 'Caskwarden Rating';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Exceptional)
    {
        Caption = 'Exceptional';
    }
    value(2; Strong)
    {
        Caption = 'Strong';
    }
    value(3; Satisfactory)
    {
        Caption = 'Satisfactory';
    }
    value(4; NeedsImprovement)
    {
        Caption = 'Needs Improvement';
    }
}
