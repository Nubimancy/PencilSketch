namespace Nubimancy.EnchantRefresh.Authentication;

enum 60011 AuthRequestStatus
{
    Extensible = true;
    Caption = 'Auth Request Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Submitted)
    {
        Caption = 'Submitted';
    }
    value(2; InReview)
    {
        Caption = 'In Review';
    }
    value(3; AwaitingPhysicalInspection)
    {
        Caption = 'Awaiting Physical Inspection';
    }
    value(4; Certified)
    {
        Caption = 'Certified';
    }
    value(5; Rejected)
    {
        Caption = 'Rejected';
    }
    value(6; Revoked)
    {
        Caption = 'Revoked';
    }
}
