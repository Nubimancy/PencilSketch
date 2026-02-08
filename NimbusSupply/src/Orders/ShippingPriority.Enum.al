namespace Nubimancy.Supply.Orders;

/// <summary>
/// Defines shipping priority levels for sales orders.
/// </summary>
enum 81050 ShippingPriority
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Standard)
    {
        Caption = 'Standard';
    }
    value(2; Express)
    {
        Caption = 'Express';
    }
    value(3; Urgent)
    {
        Caption = 'Urgent';
    }
    value(4; Emergency)
    {
        Caption = 'Emergency';
    }
}
