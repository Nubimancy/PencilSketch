namespace Nimbus.CoreFoundation.Communication.Protocols;

/// <summary>
/// Message priority levels
/// </summary>
enum 80004 MessagePriority
{
    Extensible = false;

    value(0; Low)
    {
        Caption = 'Low';
    }
    value(1; Normal)
    {
        Caption = 'Normal';
    }
    value(2; High)
    {
        Caption = 'High';
    }
    value(3; Urgent)
    {
        Caption = 'Urgent';
    }
    value(4; Critical)
    {
        Caption = 'Critical';
    }
}
