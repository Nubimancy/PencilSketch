namespace Nubimancy.CoreFoundation.Trade;

/// <summary>
/// Result of a trade compliance validation check.
/// Indicates whether a transaction is allowed, blocked, requires approval, or needs user attention.
/// </summary>
enum 80035 ValidationResult
{
    Extensible = true;

    /// <summary>
    /// Validation passed - no restrictions apply
    /// </summary>
    value(0; Passed)
    {
        Caption = 'Passed';
    }

    /// <summary>
    /// Transaction is blocked - cannot proceed
    /// </summary>
    value(1; Blocked)
    {
        Caption = 'Blocked';
    }

    /// <summary>
    /// Warning - transaction allowed but user should review
    /// </summary>
    value(2; Warning)
    {
        Caption = 'Warning';
    }

    /// <summary>
    /// Requires approval before proceeding
    /// </summary>
    value(3; PendingApproval)
    {
        Caption = 'Pending Approval';
    }
}
