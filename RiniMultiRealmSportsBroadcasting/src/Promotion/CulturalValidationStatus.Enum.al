namespace Nubimancy.SportsBroadcasting.Promotion;

enum 55012 CulturalValidationStatus
{
    Extensible = true;
    Caption = 'Cultural Validation Status';

    value(0; NotValidated)
    {
        Caption = 'Not Validated';
    }
    value(1; Passed)
    {
        Caption = 'Passed';
    }
    value(2; PassedWithWarnings)
    {
        Caption = 'Passed with Warnings';
    }
    value(3; Failed)
    {
        Caption = 'Failed';
    }
    value(4; RequiresCitySpecificContent)
    {
        Caption = 'Requires City-Specific Content';
    }
}
