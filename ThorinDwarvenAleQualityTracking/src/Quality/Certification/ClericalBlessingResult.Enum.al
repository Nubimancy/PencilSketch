namespace Nubimancy.AleQuality.Quality;

enum 62007 ClericalBlessingResult
{
    Caption = 'Clerical Blessing Result';
    Extensible = true;

    value(0; Pending)
    {
        Caption = 'Pending';
    }
    value(1; Blessed)
    {
        Caption = 'Blessed';
    }
    value(2; Purified)
    {
        Caption = 'Purified';
    }
    value(3; Rejected)
    {
        Caption = 'Rejected';
    }
    value(4; RequiresRitual)
    {
        Caption = 'Requires Additional Ritual';
    }
}
