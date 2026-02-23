namespace Nubimancy.PatronAuction.Patronage;

/// <summary>
/// Tracks the lifecycle status of a VIP Access Event.
/// Planned: event created but not yet open for registration.
/// Open: patron registration is being accepted.
/// Full: registration count has reached the event capacity.
/// Closed: the event has taken place or been cancelled; no further registrations accepted.
/// </summary>
enum 57013 VIPAccessEventStatus
{
    Extensible = true;

    value(0; Planned)
    {
        Caption = 'Planned';
    }
    value(1; Open)
    {
        Caption = 'Open';
    }
    value(2; Full)
    {
        Caption = 'Full';
    }
    value(3; Closed)
    {
        Caption = 'Closed';
    }
}
