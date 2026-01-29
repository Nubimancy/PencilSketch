namespace Nubimancy.CoreFoundation.Geographic;

enum 80001 "Realm Type"
{
    Extensible = true;
    Caption = 'Realm Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Kingdom)
    {
        Caption = 'Kingdom';
    }
    value(2; Republic)
    {
        Caption = 'Republic';
    }
    value(3; CityState)
    {
        Caption = 'City-State';
    }
    value(4; Independent)
    {
        Caption = 'Independent';
    }
}
