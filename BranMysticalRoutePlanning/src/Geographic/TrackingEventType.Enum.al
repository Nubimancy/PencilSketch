namespace Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Tracking event types for multi-dimensional delivery tracking.
/// </summary>
enum 50000 TrackingEventType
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
    value(2; PortalTransition)
    {
        Caption = 'Portal Transition';
    }
    value(3; CustomsClearance)
    {
        Caption = 'Customs Clearance';
    }
    value(4; RouteChange)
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
    value(7; DeliveryConfirmed)
    {
        Caption = 'Delivery Confirmed';
    }
}
