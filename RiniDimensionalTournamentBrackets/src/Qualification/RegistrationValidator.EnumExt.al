namespace Nubimancy.Tournament.Qualification;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends RegistrationValidator to inject tournament qualification validation
/// into NimbusExhibition's registration acceptance flow.
/// </summary>
enumextension 53070 RiniRegistrationValidators extends RegistrationValidator
{
    value(53070; TournamentQualification)
    {
        Caption = 'Tournament Qualification';
        Implementation = IEventRegistrationValidator = TournamentQualificationValidator;
    }
}
