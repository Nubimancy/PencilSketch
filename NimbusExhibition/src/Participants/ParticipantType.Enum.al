namespace Nimbus.Exhibition.Participants;

/// <summary>
/// Participant Type - types of event participants
/// </summary>
enum 82000 ParticipantType
{
    Extensible = true;

    value(0; Fighter)
    {
        Caption = 'Fighter';
    }
    value(1; Student)
    {
        Caption = 'Student';
    }
    value(2; Visitor)
    {
        Caption = 'Visitor';
    }
    value(3; Researcher)
    {
        Caption = 'Researcher';
    }
    value(4; Volunteer)
    {
        Caption = 'Volunteer';
    }
    value(5; Trainer)
    {
        Caption = 'Trainer';
    }
}
