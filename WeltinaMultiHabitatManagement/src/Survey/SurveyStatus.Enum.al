namespace Nubimancy.MultiHabitat.Survey;

/// <summary>
/// Status values for the EcologicalSurvey workflow, tracking the progression of
/// a warden ecological assessment from initial field planning through to finalised report delivery.
/// </summary>
enum 58012 SurveyStatus
{
    Extensible = true;

    value(0; Planned)
    {
        Caption = 'Planned';
    }
    value(1; InField)
    {
        Caption = 'In Field';
    }
    value(2; DataCapture)
    {
        Caption = 'Data Capture';
    }
    value(3; DraftReport)
    {
        Caption = 'Draft Report';
    }
    value(4; Finalised)
    {
        Caption = 'Finalised';
    }
}
