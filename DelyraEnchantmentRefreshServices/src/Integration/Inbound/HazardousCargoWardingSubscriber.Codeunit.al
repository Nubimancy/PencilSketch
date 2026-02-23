namespace Nubimancy.EnchantmentRefreshServices.Integration;

/// <summary>
/// Subscribes to the OnHazardousCargoShipmentConfirmed integration event published
/// by BranArcaneScrollProcessing's WardingOrderPublisher codeunit (51006).
/// Creates an InboundServiceRequest with type HazardousCargoWarding so that
/// Delyra's enchantment workshop team can schedule and perform cargo warding
/// before Bran's shipment departs.
/// </summary>
codeunit 60041 HazardousCargoWardingSubscriber
{
    /// <summary>
    /// Handles the magical-cargo shipment confirmed event from BranArcaneScrollProcessing.
    /// Skips duplicate requests: if an open warding request already exists for the same
    /// shipment no., no new record is created.
    /// </summary>
    [EventSubscriber(ObjectType::Codeunit, 51006, 'OnHazardousCargoShipmentConfirmed', '', false, false)]
    local procedure OnHazardousCargoShipmentConfirmed_CreateWardingRequest(
        ShipmentNo: Code[20];
        CargoClassification: Text[50];
        DepartureDate: Date;
        CustomerNo: Code[20])
    var
        InboundServiceRequest: Record InboundServiceRequest;
        RequestNo: Code[20];
    begin
        // Avoid duplicate warding requests for the same shipment
        InboundServiceRequest.SetRange(SourceRecordID, ShipmentNo);
        InboundServiceRequest.SetRange(ServiceType, InboundServiceRequest.ServiceType::HazardousCargoWarding);
        InboundServiceRequest.SetFilter(Status, '%1|%2|%3',
            InboundServiceRequest.Status::New,
            InboundServiceRequest.Status::Acknowledged,
            InboundServiceRequest.Status::InProgress);
        if not InboundServiceRequest.IsEmpty() then
            exit;

        RequestNo := GenerateRequestNo();

        InboundServiceRequest.Init();
        InboundServiceRequest.RequestNo := RequestNo;
        InboundServiceRequest.SourceHero := 'Bran';
        InboundServiceRequest.SourceRecordID := ShipmentNo;
        InboundServiceRequest.ServiceType := InboundServiceRequest.ServiceType::HazardousCargoWarding;
        InboundServiceRequest.RequestedDate := DepartureDate;
        InboundServiceRequest.ReceivedDateTime := CurrentDateTime();
        InboundServiceRequest.Status := InboundServiceRequest.Status::New;
        InboundServiceRequest.Notes := BuildNotes(CargoClassification, CustomerNo);
        InboundServiceRequest.Insert(true);
    end;

    /// <summary>
    /// Builds the notes text from cargo classification and customer no.
    /// Stored in the generic Notes field because InboundServiceRequest does not
    /// have shipment-specific columns (those are Thorin's barrel columns).
    /// </summary>
    local procedure BuildNotes(CargoClassification: Text[50]; CustomerNo: Code[20]): Text[250]
    var
        NotesTxt: Text[250];
    begin
        NotesTxt := 'Cargo classification: ' + CargoClassification;
        if CustomerNo <> '' then
            NotesTxt := CopyStr(NotesTxt + ' | Customer: ' + CustomerNo, 1, MaxStrLen(NotesTxt));
        exit(NotesTxt);
    end;

    /// <summary>
    /// Generates a unique request number using the ISR prefix and current date.
    /// Follows the same pattern as InboundServiceRequestSubscriber.GenerateRequestNo().
    /// </summary>
    local procedure GenerateRequestNo(): Code[20]
    var
        InboundServiceRequest: Record InboundServiceRequest;
        DatePrefix: Code[8];
        NextSeq: Integer;
    begin
        DatePrefix := 'ISR-' + Format(Today(), 0, '<Year4><Month,2>');
        InboundServiceRequest.SetFilter(RequestNo, DatePrefix + '*');
        if InboundServiceRequest.FindLast() then
            Evaluate(NextSeq, CopyStr(InboundServiceRequest.RequestNo, StrLen(DatePrefix) + 1))
        else
            NextSeq := 0;
        exit(DatePrefix + Format(NextSeq + 1, 4, '<Integer,4><Filler Character,0>'));
    end;
}
