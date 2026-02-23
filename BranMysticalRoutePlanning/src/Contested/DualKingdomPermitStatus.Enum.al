namespace Nubimancy.MysticalRoute.Contested;

/// <summary>
/// Status lifecycle for a DualKingdomPermit.
/// </summary>
enum 50014 DualKingdomPermitStatus
{
    Extensible = true;

    value(0; Active)
    {
        Caption = 'Active';
    }
    value(1; Suspended)
    {
        Caption = 'Suspended';
    }
    value(2; Expired)
    {
        Caption = 'Expired';
    }
    value(3; Revoked)
    {
        Caption = 'Revoked';
    }
    value(4; PendingRenewal)
    {
        Caption = 'Pending Renewal';
    }
}
