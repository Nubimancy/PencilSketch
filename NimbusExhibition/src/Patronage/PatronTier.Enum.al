namespace Nimbus.Exhibition.Patronage;

/// <summary>
/// Patron Tier - patronage level classifications
/// </summary>
enum 82003 PatronTier
{
    Extensible = true;

    value(0; Bronze)
    {
        Caption = 'Bronze';
    }
    value(1; Silver)
    {
        Caption = 'Silver';
    }
    value(2; Gold)
    {
        Caption = 'Gold';
    }
    value(3; Platinum)
    {
        Caption = 'Platinum';
    }
    value(4; Diamond)
    {
        Caption = 'Diamond';
    }
    value(5; Founder)
    {
        Caption = 'Founder';
    }
}
