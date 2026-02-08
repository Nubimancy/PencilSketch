namespace Nubimancy.Exhibition.CRM;

/// <summary>
/// Classification of patron level based on relationship tier and contribution history.
/// Determines patron benefits, access levels, and recognition programs.
/// </summary>
enum 82010 PatronClassification
{
    Extensible = true;

    /// <summary>
    /// General patron - Bronze tier, basic support level
    /// </summary>
    value(0; "General Patron")
    {
        Caption = 'General Patron';
    }

    /// <summary>
    /// Contributing patron - Silver tier, regular contributor
    /// </summary>
    value(1; "Contributing Patron")
    {
        Caption = 'Contributing Patron';
    }

    /// <summary>
    /// Supporting patron - Gold tier, significant supporter
    /// </summary>
    value(2; "Supporting Patron")
    {
        Caption = 'Supporting Patron';
    }

    /// <summary>
    /// Major patron - Platinum tier, top-level benefactor
    /// </summary>
    value(3; "Major Patron")
    {
        Caption = 'Major Patron';
    }
}
