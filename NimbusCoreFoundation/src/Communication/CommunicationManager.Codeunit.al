namespace Nubimancy.CoreFoundation.Communication;

codeunit 80050 "Communication Manager"
{
    /// Logs an inter-realm communication message in the Interaction Log.
    procedure LogMessage(ContactNo: Code[20]; SourceRealmCode: Code[10]; DestRealmCode: Code[10]; ProtocolCode: Code[20]; MessageDescription: Text[100]; IsCrossBusiness: Boolean)
    var
        InteractionLogEntry: Record "Interaction Log Entry";
        NextEntryNo: Integer;
    begin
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
    end;

    /// Returns the best available protocol for communication between two realms.
    procedure GetBestProtocol(Distance: Decimal): Code[20]
    var
        CommunicationProtocol: Record "Communication Protocol";
    begin
        CommunicationProtocol.SetRange(Active, true);
        CommunicationProtocol.SetFilter("Max Distance (km)", '>=%1', Distance);
        CommunicationProtocol.SetCurrentKey("Reliability Pct");
        CommunicationProtocol.SetLoadFields(Code);
        if CommunicationProtocol.FindLast() then
            exit(CommunicationProtocol.Code);
        exit('');
    end;
}
