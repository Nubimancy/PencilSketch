namespace Nimbus.CoreFoundation.Communication.Protocols;

/// <summary>
/// Message type classifications for magical communication
/// </summary>
enum 80003 MessageType
{
    Extensible = true;

    value(0; General)
    {
        Caption = 'General';
    }
    value(1; Order)
    {
        Caption = 'Order';
    }
    value(2; Invoice)
    {
        Caption = 'Invoice';
    }
    value(3; Shipment)
    {
        Caption = 'Shipment';
    }
    value(4; Inquiry)
    {
        Caption = 'Inquiry';
    }
    value(5; Notification)
    {
        Caption = 'Notification';
    }
    value(6; Alert)
    {
        Caption = 'Alert';
    }
    value(7; Request)
    {
        Caption = 'Request';
    }
}
