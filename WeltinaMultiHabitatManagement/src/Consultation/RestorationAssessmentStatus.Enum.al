namespace Nubimancy.MultiHabitat.Consultation;

/// <summary>
/// Status values for the HabitatRestorationConsultation workflow, tracking the
/// progression of a consultation from initial client request through to final delivery.
/// </summary>
enum 58011 RestorationAssessmentStatus
{
    Extensible = true;

    value(0; Requested)
    {
        Caption = 'Requested';
    }
    value(1; InProgress)
    {
        Caption = 'In Progress';
    }
    value(2; DraftComplete)
    {
        Caption = 'Draft Complete';
    }
    value(3; ClientReview)
    {
        Caption = 'Client Review';
    }
    value(4; Delivered)
    {
        Caption = 'Delivered';
    }
}
