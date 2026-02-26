namespace Nubimancy.Exhibition.Event;

/// <summary>Default pass-through validator. Always returns true (no special requirements).</summary>
codeunit 82068 StandardRegistrationValidator implements IEventRegistrationValidator
{
    procedure ValidateRegistration(var RegistrationEntry: Record RegistrationEntry): Boolean
    begin
        exit(true);
    end;

    procedure GetValidatorName(): Text[50]
    begin
        exit('Standard');
    end;
}
