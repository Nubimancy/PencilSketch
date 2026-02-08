namespace Nubimancy.Manufacturing.Quality;

enum 83032 QualityIncidentSeverity
{
    Extensible = true;
    Caption = 'Quality Incident Severity';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Minor)
    {
        Caption = 'Minor';
    }
    value(2; Major)
    {
        Caption = 'Major';
    }
    value(3; Critical)
    {
        Caption = 'Critical';
    }
}
