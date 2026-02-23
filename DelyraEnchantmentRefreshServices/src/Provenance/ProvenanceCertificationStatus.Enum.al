namespace Nubimancy.EnchantmentRefreshServices.Integration;

/// <summary>
/// Represents the lifecycle stages of a Delyra DIM-CERT provenance authentication request
/// received from WeltinaPatronAuctionManagement.
/// </summary>
enum 60010 ProvenanceCertificationStatus
{
    Caption = 'Provenance Certification Status';
    Extensible = true;

    value(0; Received)
    {
        Caption = 'Received';
    }
    value(1; UnderReview)
    {
        Caption = 'Under Review';
    }
    value(2; Certified)
    {
        Caption = 'Certified';
    }
    value(3; Rejected)
    {
        Caption = 'Rejected';
    }
    value(4; Revoked)
    {
        Caption = 'Revoked';
    }
}
