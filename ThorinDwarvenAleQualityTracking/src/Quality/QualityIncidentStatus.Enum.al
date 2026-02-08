namespace Nubimancy.AleQuality.Quality;

enum 62017 "Quality Incident Status"
{
    Extensible = true;

    value(0; Open)
    {
        Caption = 'Open';
    }
    value(1; Investigating)
    {
        Caption = 'Investigating';
    }
    value(2; RootCauseIdentified)
    {
        Caption = 'Root Cause Identified';
    }
    value(3; Resolved)
    {
        Caption = 'Resolved';
    }
    value(4; Closed)
    {
        Caption = 'Closed';
    }
}
