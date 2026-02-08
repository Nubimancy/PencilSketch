namespace Nubimancy.MysticalRoute.Portal;

/// <summary>
/// Days of the week for scheduling purposes.
/// Used for portal maintenance schedules and other recurring weekly activities.
/// </summary>
enum 50003 "Day of Week"
{
    Extensible = true;
    Caption = 'Day of Week';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Monday)
    {
        Caption = 'Monday';
    }
    value(2; Tuesday)
    {
        Caption = 'Tuesday';
    }
    value(3; Wednesday)
    {
        Caption = 'Wednesday';
    }
    value(4; Thursday)
    {
        Caption = 'Thursday';
    }
    value(5; Friday)
    {
        Caption = 'Friday';
    }
    value(6; Saturday)
    {
        Caption = 'Saturday';
    }
    value(7; Sunday)
    {
        Caption = 'Sunday';
    }
}
