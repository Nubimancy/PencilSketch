namespace Nubimancy.AleQuality.Brewery;

enum 62008 ExclusivityType
{
    Caption = 'Exclusivity Type';
    Extensible = true;

    value(0; Full)
    {
        Caption = 'Full';
    }
    value(1; Regional)
    {
        Caption = 'Regional';
    }
    value(2; Category)
    {
        Caption = 'Category';
    }
}
