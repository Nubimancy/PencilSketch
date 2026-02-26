namespace Nubimancy.Exhibition.Event;

/// <summary>
/// Extensible enum for registration validation strategies.
/// Hero PTEs extend this enum to inject custom validation into NimbusExhibition's
/// registration acceptance flow without requiring NimbusExhibition to know about them.
/// </summary>
enum 82070 RegistrationValidator implements IEventRegistrationValidator
{
    Extensible = true;

    value(0; Standard)
    {
        Caption = 'Standard';
        Implementation = IEventRegistrationValidator = StandardRegistrationValidator;
    }
}
