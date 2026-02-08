namespace Nubimancy.CoreFoundation.Communication;

codeunit 80050 CommunicationManager
{
    /// Logs an inter-realm communication message in the Interaction Log.
    procedure LogMessage(ContactNo: Code[20]; SourceRealmCode: Code[10]; DestRealmCode: Code[10]; ProtocolCode: Code[20]; MessageDescription: Text[100]; IsCrossBusiness: Boolean)
    var
        InteractionLogEntry: Record "Interaction Log Entry";
        IntEvents: Codeunit IntegrationEvents;
        NextEntryNo: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeLogMessage(ContactNo, SourceRealmCode, DestRealmCode, ProtocolCode, MessageDescription, IsCrossBusiness, IsHandled);
        if IsHandled then
            exit;

        InteractionLogEntry.LockTable();
        if InteractionLogEntry.FindLast() then
            NextEntryNo := InteractionLogEntry."Entry No." + 1
        else
            NextEntryNo := 1;

        InteractionLogEntry.Init();
        InteractionLogEntry."Entry No." := NextEntryNo;
        InteractionLogEntry."Contact No." := ContactNo;
        InteractionLogEntry.Description := MessageDescription;
        InteractionLogEntry.Date := Today();
        InteractionLogEntry."Source Realm Code" := SourceRealmCode;
        InteractionLogEntry."Destination Realm Code" := DestRealmCode;
        InteractionLogEntry."Protocol Code" := ProtocolCode;
        InteractionLogEntry."Cross Business" := IsCrossBusiness;
        InteractionLogEntry.Insert(true);

        IntEvents.OnAfterLogMessage(InteractionLogEntry);
    end;

    /// Returns the best available protocol for communication between two realms.
    procedure GetBestProtocol(Distance: Decimal): Code[20]
    var
        CommunicationSetup: Record CommunicationSetup;
        CommunicationProtocol: Record "Communication Protocol";
        IntEvents: Codeunit IntegrationEvents;
        ProtocolCode: Code[20];
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeGetBestProtocol(Distance, ProtocolCode, IsHandled);
        if IsHandled then
            exit(ProtocolCode);

        CommunicationProtocol.SetRange(Active, true);
        CommunicationProtocol.SetFilter("Max Distance (km)", '>=%1', Distance);
        CommunicationProtocol.SetCurrentKey("Reliability Pct");
        CommunicationProtocol.SetLoadFields(Code);
        if CommunicationProtocol.FindLast() then
            ProtocolCode := CommunicationProtocol.Code
        else begin
            IntEvents.OnGetBestProtocolNotFound(Distance, ProtocolCode, IsHandled);
            if not IsHandled then begin
                CommunicationSetup.GetRecordOnce();
                ProtocolCode := CommunicationSetup.GetDefaultProtocol();
            end;
        end;

        IntEvents.OnAfterGetBestProtocol(Distance, ProtocolCode);
        exit(ProtocolCode);
    end;
}
