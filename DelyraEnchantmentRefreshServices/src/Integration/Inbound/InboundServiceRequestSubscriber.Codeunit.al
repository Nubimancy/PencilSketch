namespace Nubimancy.EnchantmentRefreshServices.Integration;

/// Subscribes to cross-extension integration events from Thorin's AleQualityTracking
/// and other hero extensions. Creates InboundServiceRequest records to queue work
/// for Delyra's enchantment refresh team.
codeunit 60040 InboundServiceRequestSubscriber
{
    /// Handles the barrel re-enchantment scheduled event published by
    /// ThorinDwarvenAleQualityTracking's ReEnchantmentOrderPublisher.
    /// Creates an InboundServiceRequest for Delyra's team to action.
    [EventSubscriber(ObjectType::Codeunit, 62799, 'OnBarrelReEnchantmentScheduled', '', false, false)]
    local procedure OnBarrelReEnchantmentScheduled_CreateRequest(BarrelNo: Code[20]; BarrelDescription: Text[100]; ReEnchantmentDate: Date; EnchantmentType: Text[50]; RequestedByUserID: Text[50])
    var
        InboundServiceRequest: Record InboundServiceRequest;
        RequestNo: Code[20];
    begin
        // Avoid duplicate requests: if an open request already exists for this barrel, skip
        InboundServiceRequest.SetRange(BarrelNo, BarrelNo);
        InboundServiceRequest.SetFilter(Status, '%1|%2|%3',
            InboundServiceRequest.Status::New,
            InboundServiceRequest.Status::Acknowledged,
            InboundServiceRequest.Status::InProgress);
        if not InboundServiceRequest.IsEmpty() then
            exit;

        RequestNo := GenerateRequestNo();

        InboundServiceRequest.Init();
        InboundServiceRequest.RequestNo := RequestNo;
        InboundServiceRequest.SourceHero := 'Thorin';
        InboundServiceRequest.SourceRecordID := BarrelNo;
        InboundServiceRequest.ServiceType := InboundServiceRequest.ServiceType::BarrelReEnchantment;
        InboundServiceRequest.RequestedDate := ReEnchantmentDate;
        InboundServiceRequest.ReceivedDateTime := CurrentDateTime();
        InboundServiceRequest.Status := InboundServiceRequest.Status::New;
        InboundServiceRequest.BarrelNo := BarrelNo;
        InboundServiceRequest.BarrelDescription := CopyStr(BarrelDescription, 1, MaxStrLen(InboundServiceRequest.BarrelDescription));
        InboundServiceRequest.CurrentEnchantmentType := CopyStr(EnchantmentType, 1, MaxStrLen(InboundServiceRequest.CurrentEnchantmentType));
        InboundServiceRequest.RequestedByUserID := CopyStr(RequestedByUserID, 1, MaxStrLen(InboundServiceRequest.RequestedByUserID));
        InboundServiceRequest.Insert(true);
    end;

    /// Generates a unique request number using the source prefix and date.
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
