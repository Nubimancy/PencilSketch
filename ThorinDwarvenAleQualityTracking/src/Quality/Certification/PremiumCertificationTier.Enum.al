namespace Nubimancy.AleQuality.Quality;

enum 62006 PremiumCertificationTier
{
    Caption = 'Premium Certification Tier';
    Extensible = true;

    value(0; None)
    {
        Caption = 'None';
    }
    value(1; Standard)
    {
        Caption = 'Standard';
    }
    value(2; MasterBrewer)
    {
        Caption = 'Master Brewer';
    }
    value(3; Reserve)
    {
        Caption = 'Reserve';
    }
    value(4; ClericalBlessing)
    {
        Caption = 'Clerical Blessing';
    }
}
