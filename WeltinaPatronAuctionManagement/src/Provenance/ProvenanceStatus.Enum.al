namespace Nubimancy.PatronAuction.Provenance;

enum 57004 "Provenance Status"
{
    Extensible = true;

    value(0; ' ')
    {
        Caption = ' ';
    }
    value(1; 'Documented')
    {
        Caption = 'Documented';
    }
    value(2; 'Certified')
    {
        Caption = 'Certified';
    }
    value(3; 'Transferred')
    {
        Caption = 'Transferred';
    }
}
