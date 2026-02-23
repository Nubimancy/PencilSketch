namespace Weltina.HabitatManagement.Integration;

/// <summary>
/// Tracks the habitat and care preparation status for an inbound creature transport.
/// </summary>
enum 58013 CreatureTransportCareStatus
{
    Extensible = true;

    value(0; Received)
    {
        Caption = 'Received';
    }
    value(1; HabitatAssigned)
    {
        Caption = 'Habitat Assigned';
    }
    value(2; CareProtocolPrepared)
    {
        Caption = 'Care Protocol Prepared';
    }
    value(3; ReadyToReceive)
    {
        Caption = 'Ready to Receive';
    }
    value(4; CreaturesArrived)
    {
        Caption = 'Creatures Arrived';
    }
    value(5; IntakeComplete)
    {
        Caption = 'Intake Complete';
    }
}
