namespace Nubimancy.EnchantRefresh.Process;

/// <summary>
/// Represents the status of a refresh order.
/// </summary>
enum 60004 RefreshOrderStatus
{
    Extensible = true;
    Caption = 'Refresh Order Status';

    /// <summary>
    /// Order is open and not yet started.
    /// </summary>
    value(0; Open)
    {
        Caption = 'Open';
    }
    /// <summary>
    /// Order is in progress.
    /// </summary>
    value(1; InProgress)
    {
        Caption = 'In Progress';
    }
    /// <summary>
    /// Order is pending approval.
    /// </summary>
    value(2; PendingApproval)
    {
        Caption = 'Pending Approval';
    }
    /// <summary>
    /// Order is on hold.
    /// </summary>
    value(3; OnHold)
    {
        Caption = 'On Hold';
    }
    /// <summary>
    /// Order is completed.
    /// </summary>
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    /// <summary>
    /// Order is cancelled.
    /// </summary>
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
