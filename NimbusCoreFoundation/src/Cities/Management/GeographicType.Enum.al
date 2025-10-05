namespace Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Geographic type classifications for cities
/// </summary>
enum 80001 GeographicType
{
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
    }
    value(1; Floating)
    {
        Caption = 'Floating';
    }
    value(2; Underground)
    {
        Caption = 'Underground';
    }
    value(3; Coastal)
    {
        Caption = 'Coastal';
    }
    value(4; Desert)
    {
        Caption = 'Desert';
    }
    value(5; Mountain)
    {
        Caption = 'Mountain';
    }
    value(6; Forest)
    {
        Caption = 'Forest';
    }
    value(7; Volcanic)
    {
        Caption = 'Volcanic';
    }
    value(8; Frozen)
    {
        Caption = 'Frozen';
    }
    value(9; Swamp)
    {
        Caption = 'Swamp';
    }
    value(10; Portal)
    {
        Caption = 'Portal Access Only';
    }
}
