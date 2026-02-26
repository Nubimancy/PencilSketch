namespace Nubimancy.PatronAuction.Compliance;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Implements IEventRegistrationValidator for Weltina's patron creature safety checks.
/// Called by NimbusExhibition's registration acceptance flow when the PatronCreatureSafety
/// validator is active. Validates that the registration status is not Cancelled and that
/// the patron holds an ethical harvesting certification.
/// </summary>
codeunit 57071 CreatureSafetyValidator implements IEventRegistrationValidator
{
    /// <summary>
    /// Validates a RegistrationEntry for patron creature safety compliance.
    /// Returns false if the registration is cancelled or if the patron has not been
    /// certified for ethical harvesting; returns true otherwise.
    /// </summary>
    procedure ValidateRegistration(var RegistrationEntry: Record RegistrationEntry): Boolean
    begin
        if RegistrationEntry.RegistrationStatus = RegistrationEntry.RegistrationStatus::Cancelled then
            exit(false);

        if not RegistrationEntry.EthicalHarvestingCertified then
            exit(false);

        exit(true);
    end;

    /// <summary>
    /// Returns the display name used in rejection messages.
    /// </summary>
    procedure GetValidatorName(): Text[50]
    begin
        exit('Patron Creature Safety');
    end;
}
