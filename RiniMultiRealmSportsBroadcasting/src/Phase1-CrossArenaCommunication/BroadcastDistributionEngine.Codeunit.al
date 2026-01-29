namespace Nubimancy.SportsBroadcasting.Communication;

using Nubimancy.SportsBroadcasting.Enums;
using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.CoreFoundation.Communication;

codeunit 55300 "Broadcast Distribution Engine"
{
    /// Distributes a broadcast message to all arena cities via the appropriate communication protocol.
    procedure DistributeMessage(var BroadcastMessage: Record "Broadcast Message")
    var
        City: Record City;
        CommunicationManager: Codeunit "Communication Manager";
        ProtocolCode: Code[20];
    begin
        BroadcastMessage.TestField("Message Subject");
        BroadcastMessage.TestField("Message Body");
        BroadcastMessage.TestField("Source City Code");

        if BroadcastMessage."Is Emergency" then
            BroadcastMessage."Broadcast Channel" := "Broadcast Channel"::Emergency;

        City.SetFilter(Code, '<>%1', BroadcastMessage."Source City Code");
        if City.FindSet() then
            repeat
                CreateDeliveryEntry(BroadcastMessage, City.Code);
            until City.Next() = 0;

        BroadcastMessage."Message Status" := "Broadcast Message Status"::Queued;
        BroadcastMessage."Sent Date-Time" := CurrentDateTime();
        BroadcastMessage.Modify(true);
    end;

    /// Distributes a broadcast message to a specific destination city.
    procedure DistributeToCity(var BroadcastMessage: Record "Broadcast Message"; DestCityCode: Code[20])
    begin
        BroadcastMessage.TestField("Message Subject");
        BroadcastMessage.TestField("Message Body");

        CreateDeliveryEntry(BroadcastMessage, DestCityCode);

        BroadcastMessage."Message Status" := "Broadcast Message Status"::Queued;
        BroadcastMessage."Sent Date-Time" := CurrentDateTime();
        BroadcastMessage.Modify(true);
    end;

    /// Creates an individual delivery tracking entry for a target city.
    local procedure CreateDeliveryEntry(SourceMessage: Record "Broadcast Message"; DestCityCode: Code[20])
    var
        DeliveryMessage: Record "Broadcast Message";
    begin
        DeliveryMessage.Init();
        DeliveryMessage."Entry No." := 0;
        DeliveryMessage."Message Subject" := SourceMessage."Message Subject";
        DeliveryMessage."Message Body" := SourceMessage."Message Body";
        DeliveryMessage."Broadcast Channel" := SourceMessage."Broadcast Channel";
        DeliveryMessage."Source City Code" := SourceMessage."Source City Code";
        DeliveryMessage."Destination City Code" := DestCityCode;
        DeliveryMessage."Event No." := SourceMessage."Event No.";
        DeliveryMessage."Is Emergency" := SourceMessage."Is Emergency";
        DeliveryMessage.Priority := SourceMessage.Priority;
        DeliveryMessage."Message Status" := "Broadcast Message Status"::"In Transit";
        DeliveryMessage."Sent Date-Time" := CurrentDateTime();
        DeliveryMessage.Insert(true);
    end;

    /// Marks a broadcast message as successfully delivered.
    procedure ConfirmDelivery(var BroadcastMessage: Record "Broadcast Message")
    begin
        BroadcastMessage."Message Status" := "Broadcast Message Status"::Delivered;
        BroadcastMessage."Delivered Date-Time" := CurrentDateTime();
        BroadcastMessage.Modify(true);
    end;

    /// Marks a broadcast message as failed with reason.
    procedure FailDelivery(var BroadcastMessage: Record "Broadcast Message"; FailureReason: Text[250])
    begin
        BroadcastMessage."Message Status" := "Broadcast Message Status"::Failed;
        BroadcastMessage."Failure Reason" := FailureReason;
        BroadcastMessage."Retry Count" += 1;
        BroadcastMessage.Modify(true);
    end;

    /// Creates an emergency broadcast for schedule changes or cancellations.
    procedure CreateEmergencyBroadcast(EventNo: Code[20]; SourceCityCode: Code[20]; MessageText: Text[2048])
    var
        BroadcastMessage: Record "Broadcast Message";
    begin
        BroadcastMessage.Init();
        BroadcastMessage."Entry No." := 0;
        BroadcastMessage."Message Subject" := 'EMERGENCY: Schedule Change';
        BroadcastMessage."Message Body" := MessageText;
        BroadcastMessage."Event No." := EventNo;
        BroadcastMessage."Source City Code" := SourceCityCode;
        BroadcastMessage."Is Emergency" := true;
        BroadcastMessage.Priority := 1;
        BroadcastMessage."Broadcast Channel" := "Broadcast Channel"::Emergency;
        BroadcastMessage.Insert(true);

        DistributeMessage(BroadcastMessage);
    end;
}
