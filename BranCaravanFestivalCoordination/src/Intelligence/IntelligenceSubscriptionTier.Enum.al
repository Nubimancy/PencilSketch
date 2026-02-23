namespace Nubimancy.CaravanFestival.Intelligence;

enum 52011 IntelligenceSubscriptionTier
{
    Extensible = true;
    Caption = 'Intelligence Subscription Tier';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Basic)
    {
        Caption = 'Basic';
    }
    value(2; Standard)
    {
        Caption = 'Standard';
    }
    value(3; Premium)
    {
        Caption = 'Premium';
    }
    value(4; Exclusive)
    {
        Caption = 'Exclusive';
    }
}
