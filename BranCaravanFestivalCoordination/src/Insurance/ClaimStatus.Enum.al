namespace Nubimancy.CaravanFestival.Insurance;

enum 52008 ClaimStatus
{
    Extensible = true;
    Caption = 'Claim Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Open)
    {
        Caption = 'Open';
    }
    value(2; UnderReview)
    {
        Caption = 'Under Review';
    }
    value(3; Approved)
    {
        Caption = 'Approved';
    }
    value(4; Rejected)
    {
        Caption = 'Rejected';
    }
    value(5; Settled)
    {
        Caption = 'Settled';
    }
}
