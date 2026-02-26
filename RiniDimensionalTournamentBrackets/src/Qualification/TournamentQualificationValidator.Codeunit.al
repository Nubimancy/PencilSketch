namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Validates that a fighter's RegistrationEntry meets tournament qualification requirements.
/// Registered as the IEventRegistrationValidator implementation for the TournamentQualification
/// enum value, called by NimbusExhibition during registration acceptance.
/// </summary>
codeunit 53071 TournamentQualificationValidator implements IEventRegistrationValidator
{
    /// <summary>
    /// Validates that the registration entry is in a status acceptable for tournament entry.
    /// Returns false (via Error) if the fighter's registration status does not permit entry.
    /// </summary>
    procedure ValidateRegistration(var RegistrationEntry: Record "Registration Entry"): Boolean
    begin
        if RegistrationEntry."Registration Status" = "Registration Status"::Cancelled then
            Error('Fighter registration has been cancelled and is not eligible for tournament entry.');

        if RegistrationEntry."Registration Status" = "Registration Status"::" " then
            Error('Fighter registration status is not set. Registration must be Pending or Confirmed for tournament entry.');

        exit(true);
    end;

    /// <summary>Returns the display name for this validator, used in rejection messages.</summary>
    procedure GetValidatorName(): Text[50]
    begin
        exit('Tournament Qualification');
    end;
}
