namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Defines the access tiers used to control eligibility for VIP patron experiences.
/// Standard covers general patron access; VIP gates exclusive tours and research briefings;
/// Founding gates enclosure naming ceremonies and the most exclusive private experiences.
/// The tier assigned to a VIPAccessEvent (MinAccessTier) is validated against the patron's
/// current PatronageLevel by PatronAccessChecker before registration is permitted.
/// </summary>
enum 57012 PatronAccessTier
{
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
    }
    value(1; VIP)
    {
        Caption = 'VIP';
    }
    value(2; Founding)
    {
        Caption = 'Founding';
    }
}
