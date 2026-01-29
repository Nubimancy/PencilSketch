namespace Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Tracking event types for multi-dimensional delivery tracking.
/// </summary>
enum 50000 "Tracking Event Type"
{
    Extensible = true;
    Caption = 'Tracking Event Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Departed)
    {
        Caption = 'Departed';
    }
    value(2; "Portal Transition")
    {
        Caption = 'Portal Transition';
    }
    value(3; "Customs Clearance")
    {
        Caption = 'Customs Clearance';
    }
    value(4; "Route Change")
    {
        Caption = 'Route Change';
    }
    value(5; Arrived)
    {
        Caption = 'Arrived';
    }
    value(6; Delayed)
    {
        Caption = 'Delayed';
    }
    value(7; "Delivery Confirmed")
    {
        Caption = 'Delivery Confirmed';
    }
}
