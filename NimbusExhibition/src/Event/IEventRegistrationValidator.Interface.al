namespace Nubimancy.Exhibition.Event;

/// <summary>
/// Implemented by extensions that provide custom registration validation logic.
/// NimbusExhibition fans out to all registered RegistrationValidator enum values
/// when a RegistrationEntry is accepted. Extensions register by extending RegistrationValidator.
/// </summary>
interface IEventRegistrationValidator
{
    /// <summary>
    /// Called when a RegistrationEntry is being accepted. Return false to reject.
    /// </summary>
    procedure ValidateRegistration(var RegistrationEntry: Record RegistrationEntry): Boolean;
    /// <summary>Returns a display name for this validator (used in rejection messages).</summary>
    procedure GetValidatorName(): Text[50];
}
