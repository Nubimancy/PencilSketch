namespace Nubimancy.PatronAuction.Integration;

using Nubimancy.PatronAuction.Provenance;

/// <summary>
/// Sends component provenance data to DelyraEnchantmentRefreshServices for authentication
/// when an auction lot containing magical components is created or finalised.
/// Delyra's team uses the provenance payload to issue a DIM-CERT equivalent (ProvenanceAuthRecord)
/// that buyers receive alongside their auction purchase as a certificate of authenticated origin.
/// </summary>
codeunit 57041 ProvenanceAuthPublisher
{
    /// <summary>
    /// Called when an auction lot's provenance documentation is complete and ready for
    /// Delyra's authentication workflow. Raises OnAuctionLotProvenanceReady so that the
    /// DelyraEnchantmentRefreshServices subscriber can create a ProvenanceAuthRecord.
    /// </summary>
    /// <param name="LotNo">The auction lot number whose provenance is being published.</param>
    procedure PublishProvenanceReady(LotNo: Code[20])
    var
        ComponentProvenance: Record "Component Provenance";
        IntEvents: Codeunit IntegrationEvents;
        SpeciesCode: Code[20];
        ComponentType: Text[50];
        HarvestDate: Date;
        SustainabilityCertified: Boolean;
        CollectionMethod: Text[100];
        OriginRegion: Text[100];
    begin
        // Retrieve the primary provenance record for this lot (first by lot, latest harvest date)
        ComponentProvenance.SetRange(LotNo, LotNo);
        ComponentProvenance.SetCurrentKey(LotNo);
        if not ComponentProvenance.FindFirst() then
            exit;

        SpeciesCode := ComponentProvenance.SpeciesCode;
        ComponentType := ComponentProvenance.ComponentType;
        HarvestDate := ComponentProvenance.CollectionDate;
        SustainabilityCertified := ComponentProvenance.SustainabilityCertified;
        CollectionMethod := ComponentProvenance.CollectionMethod;
        OriginRegion := ComponentProvenance.OriginRegion;

        IntEvents.OnAuctionLotProvenanceReady(
            LotNo,
            SpeciesCode,
            ComponentType,
            HarvestDate,
            SustainabilityCertified,
            CollectionMethod,
            OriginRegion);
    end;
}
