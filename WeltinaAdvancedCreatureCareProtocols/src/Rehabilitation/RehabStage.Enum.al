namespace Nubimancy.CreatureCare.Rehabilitation;

enum 56011 RehabStage
{
    Extensible = true;

    value(0; Intake)
    {
        Caption = 'Intake';
    }
    value(1; Stabilisation)
    {
        Caption = 'Stabilisation';
    }
    value(2; ActiveRehabilitation)
    {
        Caption = 'Active Rehabilitation';
    }
    value(3; PreRelease)
    {
        Caption = 'Pre-Release';
    }
    value(4; Closed)
    {
        Caption = 'Closed';
    }
}
