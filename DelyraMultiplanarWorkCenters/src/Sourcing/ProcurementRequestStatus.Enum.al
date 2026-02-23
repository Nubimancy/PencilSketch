namespace Nubimancy.MultiPlanar.Sourcing;

enum 59010 ProcurementRequestStatus
{
    Extensible = true;

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; Submitted)
    {
        Caption = 'Submitted';
    }
    value(2; VendorIdentified)
    {
        Caption = 'Vendor Identified';
    }
    value(3; UnderNegotiation)
    {
        Caption = 'Under Negotiation';
    }
    value(4; Fulfilled)
    {
        Caption = 'Fulfilled';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
