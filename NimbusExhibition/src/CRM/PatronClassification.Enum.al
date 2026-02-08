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
    value(0; GeneralPatron)
    {
        Caption = 'General Patron';
    }

    /// <summary>
    /// Contributing patron - Silver tier, regular contributor
    /// </summary>
    value(1; ContributingPatron)
    {
        Caption = 'Contributing Patron';
    }

    /// <summary>
    /// Supporting patron - Gold tier, significant supporter
    /// </summary>
    value(2; SupportingPatron)
    {
        Caption = 'Supporting Patron';
    }

    /// <summary>
    /// Major patron - Platinum tier, top-level benefactor
    /// </summary>
    value(3; MajorPatron)
    {
        Caption = 'Major Patron';
    }
}
