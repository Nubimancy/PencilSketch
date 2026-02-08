namespace Nubimancy.Exhibition.CRM;

/// <summary>
/// Relationship tier classification based on patron engagement and contribution history.
/// Determines patron benefits, access levels, and recognition programs.
/// Replaces the legacy Option field with a proper enum structure.
/// </summary>
enum 82011 RelationshipTier
{
    Extensible = true;

    /// <summary>
    /// Bronze tier - Base level patron with standard access
    /// </summary>
    value(0; Bronze)
    {
        Caption = 'Bronze';
    }

    /// <summary>
    /// Silver tier - Contributing patron with enhanced benefits
    /// </summary>
    value(1; Silver)
    {
        Caption = 'Silver';
    }

    /// <summary>
    /// Gold tier - Supporting patron with premium access
    /// </summary>
    value(2; Gold)
    {
        Caption = 'Gold';
    }

    /// <summary>
    /// Platinum tier - Top-level patron with exclusive benefits
    /// </summary>
    value(3; Platinum)
    {
        Caption = 'Platinum';
    }
}
