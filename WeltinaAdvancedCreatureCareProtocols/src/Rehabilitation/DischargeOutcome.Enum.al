namespace Nubimancy.CreatureCare.Rehabilitation;

enum 56012 DischargeOutcome
{
    Extensible = true;

    value(0; Released)
    {
        Caption = 'Released';
    }
    value(1; Transferred)
    {
        Caption = 'Transferred';
    }
    value(2; PermanentResident)
    {
        Caption = 'Permanent Resident';
    }
}
