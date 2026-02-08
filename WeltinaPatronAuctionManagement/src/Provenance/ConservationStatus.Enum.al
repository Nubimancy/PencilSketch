namespace Nubimancy.PatronAuction.Provenance;

/// <summary>
/// Represents the conservation status of a species for regulatory compliance.
/// Used to track species conservation levels for ethical sourcing and trade compliance.
/// </summary>
enum 57005 ConservationStatus
{
    Extensible = true;
    Caption = 'Conservation Status';

    /// <summary>
    /// Blank/unspecified conservation status.
    /// </summary>
    value(0; ' ')
    {
        Caption = ' ';
    }

    /// <summary>
    /// Species with abundant populations and no conservation concerns.
    /// </summary>
    value(1; Abundant)
    {
        Caption = 'Abundant';
    }

    /// <summary>
    /// Species with stable populations under normal conditions.
    /// </summary>
    value(2; Stable)
    {
        Caption = 'Stable';
    }

    /// <summary>
    /// Species facing potential decline requiring monitoring.
    /// </summary>
    value(3; Threatened)
    {
        Caption = 'Threatened';
    }

    /// <summary>
    /// Species at risk of extinction requiring protection.
    /// May be subject to trade restrictions.
    /// </summary>
    value(4; Endangered)
    {
        Caption = 'Endangered';
    }
}
