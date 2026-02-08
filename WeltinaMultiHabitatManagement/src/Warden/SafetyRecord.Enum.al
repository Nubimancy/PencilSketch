namespace Nubimancy.MultiHabitat.Warden;

enum 58006 SafetyRecord
{
    Extensible = true;
    Caption = 'Safety Record';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; NoIncidents)
    {
        Caption = 'No Incidents';
    }
    value(2; MinorIncident)
    {
        Caption = 'Minor Incident';
    }
    value(3; MajorIncident)
    {
        Caption = 'Major Incident';
    }
}
