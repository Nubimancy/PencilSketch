namespace Nubimancy.SportsBroadcasting.Communication;

using Nubimancy.Core.Geography;
using Nubimancy.SportsBroadcasting.Integration;

codeunit 55000 BroadcastDistributionEngine
{
    /// <summary>
    /// Routes broadcast messages to appropriate cities via communication protocols.
    /// Integrates with Nimbus Core Communication Hub for multi-channel delivery.
    /// </summary>

    procedure DistributeBroadcast(var BroadcastMessage: Record "Broadcast Message")
    var
        BroadcastRecipient: Record "Broadcast Recipient";
        IntEvents: Codeunit IntegrationEvents;
        InvalidStatusErr: Label 'Broadcast message must be in Ready to Send status. Current status: %1', Comment = '%1 = Status';
        ErrorInfo: ErrorInfo;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeDistributeBroadcast(BroadcastMessage, IsHandled);
        if IsHandled then
            exit;

        if BroadcastMessage.Status <> BroadcastMessage.Status::"Ready to Send" then begin
            ErrorInfo.Title := 'Invalid Broadcast Status';
            ErrorInfo.Message := StrSubstNo(InvalidStatusErr, BroadcastMessage.Status);
            ErrorInfo.AddAction('Edit Broadcast Message', Codeunit::"Broadcast Distribution Engine", 'EditBroadcast');
            ErrorInfo.AddAction('Change Status', Codeunit::"Broadcast Distribution Engine", 'ChangeBroadcastStatus');
            Error(ErrorInfo);
        end;

        BroadcastMessage.Status := BroadcastMessage.Status::Sending;
        BroadcastMessage."Sent Date Time" := CurrentDateTime();
        BroadcastMessage.Modify();

        BroadcastRecipient.SetRange("Message No.", BroadcastMessage."Message No.");
        if BroadcastRecipient.FindSet() then
            repeat
                SendToRecipient(BroadcastMessage, BroadcastRecipient);
            until BroadcastRecipient.Next() = 0;

        UpdateBroadcastStatus(BroadcastMessage);

        IntEvents.OnAfterDistributeBroadcast(BroadcastMessage, true);
    end;

    local procedure SendToRecipient(var BroadcastMessage: Record "Broadcast Message"; var BroadcastRecipient: Record "Broadcast Recipient")
    var
        City: Record City;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeSendToRecipient(BroadcastRecipient, IsHandled);
        if IsHandled then
            exit;

        BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::"In Transit";
        BroadcastRecipient.Modify();

        case BroadcastRecipient."Recipient Type" of
            BroadcastRecipient."Recipient Type"::City:
                begin
                    if City.Get(BroadcastRecipient."Recipient Code") then begin
                        if ValidateDeliveryToCity(City, BroadcastMessage) then
                            SendViaChannel(BroadcastMessage, BroadcastRecipient, City)
                        else begin
                            BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::Blocked;
                            BroadcastRecipient."Failure Reason" := 'City under communication blackout or cultural restriction';
                            BroadcastRecipient.Modify();
                        end;
                    end else begin
                        BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::Failed;
                        BroadcastRecipient."Failure Reason" := StrSubstNo('City %1 not found', BroadcastRecipient."Recipient Code");
                        BroadcastRecipient.Modify();
                    end;
                end;
            BroadcastRecipient."Recipient Type"::"Tavern Hub":
                SendToTavernNetwork(BroadcastMessage, BroadcastRecipient);
            BroadcastRecipient."Recipient Type"::"Specific Contact":
                SendToSpecificContact(BroadcastMessage, BroadcastRecipient);
        end;

        IntEvents.OnAfterSendToRecipient(BroadcastRecipient, BroadcastRecipient."Delivery Status");
    end;

    local procedure ValidateDeliveryToCity(City: Record City; BroadcastMessage: Record "Broadcast Message"): Boolean
    begin
        // Check for communication blackouts, cultural restrictions
        // Integration point with Nimbus Core Communication Hub
        // For now, allow all deliveries
        exit(true);
    end;

    local procedure SendViaChannel(BroadcastMessage: Record "Broadcast Message"; var BroadcastRecipient: Record "Broadcast Recipient"; City: Record City)
    var
        InteractionLogEntryNo: Integer;
    begin
        // Determine best channel based on city preferences and message priority
        if BroadcastRecipient."Channel Used" = BroadcastRecipient."Channel Used"::" " then
            BroadcastRecipient."Channel Used" := DetermineOptimalChannel(BroadcastMessage, City);

        // Integration point: Create Interaction Log Entry via Nimbus Core
        InteractionLogEntryNo := CreateInteractionLogEntry(BroadcastMessage, BroadcastRecipient);
        BroadcastRecipient."Interaction Log Entry No." := InteractionLogEntryNo;

        // Simulate delivery based on channel and priority
        if SimulateDelivery(BroadcastMessage, BroadcastRecipient) then begin
            BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::Delivered;
            BroadcastRecipient."Delivery Date Time" := CurrentDateTime();
        end else begin
            BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::Failed;
            BroadcastRecipient."Failure Reason" := 'Channel delivery failure';
        end;

        BroadcastRecipient.Modify();
    end;

    local procedure DetermineOptimalChannel(BroadcastMessage: Record "Broadcast Message"; City: Record City): Enum "Broadcast Channel"
    begin
        // Priority-based channel selection
        case BroadcastMessage.Priority of
            BroadcastMessage.Priority::Emergency:
                exit("Broadcast Channel"::"Magical Communication");
            BroadcastMessage.Priority::Urgent:
                exit("Broadcast Channel"::"Crystal Broadcasting");
            else
                exit(BroadcastMessage."Distribution Channel");
        end;
    end;

    local procedure CreateInteractionLogEntry(BroadcastMessage: Record "Broadcast Message"; BroadcastRecipient: Record "Broadcast Recipient"): Integer
    begin
        // Integration point: Create entry in BC Interaction Log Entry table
        // Extended by Nimbus Core for broadcast message tracking
        // Returns entry number for reference
        exit(0); // Placeholder - requires Nimbus Core integration
    end;

    local procedure SimulateDelivery(BroadcastMessage: Record "Broadcast Message"; BroadcastRecipient: Record "Broadcast Recipient"): Boolean
    begin
        // Simulate 95% success rate for testing
        exit(Random(100) <= 95);
    end;

    local procedure SendToTavernNetwork(BroadcastMessage: Record "Broadcast Message"; var BroadcastRecipient: Record "Broadcast Recipient")
    begin
        // Integration point: Thorin's Port & Pour tavern network
        BroadcastRecipient."Channel Used" := BroadcastRecipient."Channel Used"::"Tavern Announcements";
        BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::Delivered;
        BroadcastRecipient."Delivery Date Time" := CurrentDateTime();
        BroadcastRecipient.Modify();
    end;

    local procedure SendToSpecificContact(BroadcastMessage: Record "Broadcast Message"; var BroadcastRecipient: Record "Broadcast Recipient")
    begin
        BroadcastRecipient."Channel Used" := BroadcastRecipient."Channel Used"::"Scroll Network";
        BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::Delivered;
        BroadcastRecipient."Delivery Date Time" := CurrentDateTime();
        BroadcastRecipient.Modify();
    end;

    local procedure UpdateBroadcastStatus(var BroadcastMessage: Record "Broadcast Message")
    var
        BroadcastRecipient: Record "Broadcast Recipient";
        IntEvents: Codeunit IntegrationEvents;
        DeliveredCount: Integer;
        InTransitCount: Integer;
        FailedCount: Integer;
        TotalCount: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeUpdateBroadcastStatus(BroadcastMessage, IsHandled);
        if IsHandled then
            exit;

        BroadcastRecipient.SetRange("Message No.", BroadcastMessage."Message No.");
        TotalCount := BroadcastRecipient.Count();

        BroadcastRecipient.SetRange("Delivery Status", BroadcastRecipient."Delivery Status"::Delivered);
        DeliveredCount := BroadcastRecipient.Count();

        BroadcastRecipient.SetRange("Delivery Status", BroadcastRecipient."Delivery Status"::"In Transit");
        InTransitCount := BroadcastRecipient.Count();

        BroadcastRecipient.SetRange("Delivery Status", BroadcastRecipient."Delivery Status"::Failed);
        FailedCount := BroadcastRecipient.Count();
        BroadcastRecipient.SetRange("Delivery Status", BroadcastRecipient."Delivery Status"::Blocked);
        FailedCount += BroadcastRecipient.Count();

        BroadcastMessage."Total Recipients" := TotalCount;
        BroadcastMessage."Delivered Count" := DeliveredCount;
        BroadcastMessage."In Transit Count" := InTransitCount;
        BroadcastMessage."Failed Count" := FailedCount;

        if DeliveredCount = TotalCount then
            BroadcastMessage.Status := BroadcastMessage.Status::Delivered
        else if (DeliveredCount > 0) and (InTransitCount = 0) then
            BroadcastMessage.Status := BroadcastMessage.Status::"Partially Delivered"
        else if (FailedCount = TotalCount) then
            BroadcastMessage.Status := BroadcastMessage.Status::Failed
        else
            BroadcastMessage.Status := BroadcastMessage.Status::Sent;

        BroadcastMessage.Modify();

        IntEvents.OnAfterUpdateBroadcastStatus(BroadcastMessage);
    end;

    procedure AddRecipient(MessageNo: Code[20]; RecipientType: Enum "Broadcast Recipient Type"; RecipientCode: Code[20]; RecipientName: Text[100])
    var
        BroadcastRecipient: Record "Broadcast Recipient";
        IntEvents: Codeunit IntegrationEvents;
        LineNo: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeAddRecipient(MessageNo, RecipientType, RecipientCode, IsHandled);
        if IsHandled then
            exit;

        BroadcastRecipient.SetRange("Message No.", MessageNo);
        if BroadcastRecipient.FindLast() then
            LineNo := BroadcastRecipient."Line No." + 10000
        else
            LineNo := 10000;

        BroadcastRecipient.Init();
        BroadcastRecipient."Message No." := MessageNo;
        BroadcastRecipient."Line No." := LineNo;
        BroadcastRecipient."Recipient Type" := RecipientType;
        BroadcastRecipient."Recipient Code" := RecipientCode;
        BroadcastRecipient."Recipient Name" := RecipientName;
        BroadcastRecipient."Delivery Status" := BroadcastRecipient."Delivery Status"::Pending;
        BroadcastRecipient.Insert();

        IntEvents.OnAfterAddRecipient(BroadcastRecipient);
    end;

    procedure AddAllCitiesAsRecipients(MessageNo: Code[20])
    var
        City: Record City;
        DistributionEngine: Codeunit "Broadcast Distribution Engine";
    begin
        City.SetLoadFields("City Code", "City Name");
        if City.FindSet() then
            repeat
                DistributionEngine.AddRecipient(MessageNo, "Broadcast Recipient Type"::City, City."City Code", City."City Name");
            until City.Next() = 0;
    end;
}
