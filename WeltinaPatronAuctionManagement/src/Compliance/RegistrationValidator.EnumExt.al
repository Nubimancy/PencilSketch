namespace Nubimancy.PatronAuction.Compliance;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends RegistrationValidator with Weltina's patron creature safety validator.
/// Registers CreatureSafetyValidator as the implementation for the PatronCreatureSafety
/// value so that NimbusExhibition's registration acceptance flow enforces Weltina's
/// ethical harvesting certification requirement.
/// </summary>
enumextension 57070 WeltinaRegistrationValidators extends RegistrationValidator
{
    /// <summary>
    /// Validates that patron registrations meet Weltina's creature safety and
    /// ethical harvesting certification standards before acceptance.
    /// </summary>
    value(57070; PatronCreatureSafety)
    {
        Caption = 'Patron Creature Safety';
        Implementation = IEventRegistrationValidator = CreatureSafetyValidator;
    }
}
