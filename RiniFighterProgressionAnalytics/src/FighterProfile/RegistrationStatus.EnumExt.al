namespace Nubimancy.FighterProgression.FighterProfile;

using Nubimancy.Exhibition.Event;

/// <summary>
/// Extends RegistrationStatus with fighter-specific statuses covering the qualification
/// assessment and medical clearance stages of the registration workflow.
/// </summary>
enumextension 54001 RiniFighterRegistrationStatus extends RegistrationStatus
{
    value(54001; QualificationAssessment)
    {
        Caption = 'Qualification Assessment';
    }
    value(54002; MedicalClearancePending)
    {
        Caption = 'Medical Clearance Pending';
    }
}
