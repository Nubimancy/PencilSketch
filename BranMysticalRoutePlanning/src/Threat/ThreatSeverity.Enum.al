namespace Nubimancy.MysticalRoute.Threat;

/// <summary>
/// Classifies the severity of a threat intelligence report.
/// Higher severities trigger automatic route-hazard flags and re-routing suggestions.
/// </summary>
enum 50015 ThreatSeverity
{
    Extensible = true;

    value(0; Low)
    {
        Caption = 'Low';
    }
    value(1; Moderate)
    {
        Caption = 'Moderate';
    }
    value(2; High)
    {
        Caption = 'High';
    }
    value(3; Critical)
    {
        Caption = 'Critical';
    }
}
