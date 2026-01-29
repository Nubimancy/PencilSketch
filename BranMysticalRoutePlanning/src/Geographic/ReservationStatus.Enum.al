namespace Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Status values for portal reservations.
/// </summary>
enum 50002 "Reservation Status"
{
    Extensible = true;
    Caption = 'Reservation Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; Confirmed)
    {
        Caption = 'Confirmed';
    }
    value(3; "In Transit")
    {
        Caption = 'In Transit';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
