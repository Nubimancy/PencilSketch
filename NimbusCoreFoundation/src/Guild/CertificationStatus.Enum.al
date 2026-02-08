namespace Nubimancy.CoreFoundation.Guild;

enum 80013 CertificationStatus
{
    Extensible = true;
    Caption = 'Certification Status';

    value(0; Active)
    {
        Caption = 'Active';
    }
    value(1; Expired)
    {
        Caption = 'Expired';
    }
    value(2; Suspended)
    {
        Caption = 'Suspended';
    }
    value(3; Revoked)
    {
        Caption = 'Revoked';
    }
}
