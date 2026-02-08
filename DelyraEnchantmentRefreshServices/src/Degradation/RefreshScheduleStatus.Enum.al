namespace Nubimancy.EnchantRefresh.Degradation;

/// <summary>
/// Represents the status of a refresh schedule entry.
/// </summary>
enum 60005 RefreshScheduleStatus
{
    Extensible = true;
    Caption = 'Refresh Schedule Status';

    /// <summary>
    /// Entry is scheduled.
    /// </summary>
    value(0; Scheduled)
    {
        Caption = 'Scheduled';
    }
    /// <summary>
    /// Entry is confirmed.
    /// </summary>
    value(1; Confirmed)
    {
        Caption = 'Confirmed';
    }
    /// <summary>
    /// Entry is in progress.
    /// </summary>
    value(2; "In Progress")
    {
        Caption = 'In Progress';
    }
    /// <summary>
    /// Entry is completed.
    /// </summary>
    value(3; Completed)
    {
        Caption = 'Completed';
    }
    /// <summary>
    /// Entry is cancelled.
    /// </summary>
    value(4; Cancelled)
    {
        Caption = 'Cancelled';
    }
    /// <summary>
    /// Entry is rescheduled.
    /// </summary>
    value(5; Rescheduled)
    {
        Caption = 'Rescheduled';
    }
}
