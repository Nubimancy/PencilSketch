namespace Nubimancy.AleQuality.Brewery;

enum 62005 BrewerySourcingContractStatus
{
    Caption = 'Brewery Sourcing Contract Status';
    Extensible = true;

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; UnderReview)
    {
        Caption = 'Under Review';
    }
    value(3; Suspended)
    {
        Caption = 'Suspended';
    }
    value(4; Expired)
    {
        Caption = 'Expired';
    }
    value(5; Terminated)
    {
        Caption = 'Terminated';
    }
}
