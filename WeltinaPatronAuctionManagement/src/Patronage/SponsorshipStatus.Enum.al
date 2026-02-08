namespace Nubimancy.PatronAuction.Patronage;

enum 57009 SponsorshipStatus
{
    Extensible = true;
    Caption = 'Sponsorship Status';

    value(0; Active)
    {
        Caption = 'Active';
    }
    value(1; Completed)
    {
        Caption = 'Completed';
    }
    value(2; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
