namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;
using Nubimancy.CommunityEvent.Setup;
using Thorin.EventOrchestration;

codeunit 64010 EventSupplyPlanner
{
    /// <summary>
    /// Generates delivery schedule from event contract requirements.
    /// Event supply staging timelines: tournament: 3 days pre-event, festival: 7 days.
    /// </summary>
    procedure GenerateDeliveryPlan(var EventContract: Record "Event Supply Contract")
    var
        EventDelivery: Record "Event Supply Delivery";
        IntEvents: Codeunit IntegrationEvents;
        StagingDays: Integer;
        DeliveryNo: Code[20];
        TotalQuantity: Decimal;
        DeliveryCount: Integer;
        IsHandled: Boolean;
        EventErrInfo: ErrorInfo;
        EventContractNoMustBeSpecifiedErr: Label 'Event contract number must be specified.';
        EventDateMustBeSpecifiedErr: Label 'Event date must be specified for contract %1.', Comment = '%1 = Contract No.';
        DeliveryPlanGeneratedMsg: Label 'Delivery plan generated for event %1. Staging date: %2 (%3 days before event).', Comment = '%1 = Event Name, %2 = Staging Date, %3 = Staging Days';
    begin
        IntEvents.OnBeforePlanEventSupply(EventContract."Contract No.", IsHandled);
        if IsHandled then
            exit;
        if EventContract."Contract No." = '' then begin
            EventErrInfo.Title := 'Event Contract Number Required';
            EventErrInfo.Message := EventContractNoMustBeSpecifiedErr;
            EventErrInfo.AddNavigationAction('View Event');
            EventErrInfo.AddAction('Edit Contract', Codeunit::"Event Supply Planner", 'GenerateDeliveryPlan');
            Error(EventErrInfo);
        end;

        if EventContract."Event Date" = 0D then begin
            EventErrInfo.Title := 'Event Date Required';
            EventErrInfo.Message := StrSubstNo(EventDateMustBeSpecifiedErr, EventContract."Contract No.");
            EventErrInfo.AddNavigationAction('View Event');
            EventErrInfo.AddAction('Edit Contract', Codeunit::"Event Supply Planner", 'GenerateDeliveryPlan');
            Error(EventErrInfo);
        end;

        // Determine staging timeline based on event type
        StagingDays := GetStagingDays(EventContract."Event Type");

        // Update contract with staging requirements
        EventContract."Staging Required Days" := StagingDays;
        EventContract."Staging Date" := CalcDate(StrSubstNo('<-%1D>', StagingDays), EventContract."Event Date");
        EventContract.Modify(true);

        // Generate delivery number
        DeliveryNo := 'DEL-' + EventContract."Contract No.";

        // Create sample delivery lines (in production, would be based on actual contract items)
        CreateDeliveryLine(EventDelivery, DeliveryNo, EventContract."Contract No.", 10000,
            'ALE-PREMIUM', 'Premium Ale', 50, EventContract."Staging Date");
        CreateDeliveryLine(EventDelivery, DeliveryNo, EventContract."Contract No.", 20000,
            'ALE-STANDARD', 'Standard Ale', 30, EventContract."Staging Date");
        CreateDeliveryLine(EventDelivery, DeliveryNo, EventContract."Contract No.", 30000,
            'ALE-SEASONAL', 'Limited Edition Seasonal', 20, EventContract."Staging Date");

        // Update contract status
        if EventContract.Status = EventContract.Status::Contracted then begin
            EventContract.Status := EventContract.Status::Planned;
            EventContract.Modify(true);
        end;

        Message(DeliveryPlanGeneratedMsg,
            EventContract."Event Name",
            EventContract."Staging Date",
            StagingDays);

        TotalQuantity := 100; // Sum of all delivery quantities
        DeliveryCount := 3; // Number of delivery lines created
        IntEvents.OnAfterPlanEventSupply(EventContract."Contract No.", TotalQuantity, DeliveryCount);
    end;

    /// <summary>
    /// Calculates event profitability: actual vs. contracted, returns, breakage.
    /// Post-event accounting and profitability analysis.
    /// </summary>
    procedure CalculateProfitability(var EventContract: Record "Event Supply Contract")
    var
        EventDelivery: Record "Event Supply Delivery";
        TotalRevenue: Decimal;
        TotalCosts: Decimal;
        Profitability: Decimal;
        ProfitErrInfo: ErrorInfo;
        EventContractNoMustBeSpecifiedErr: Label 'Event contract number must be specified.';
        ProfitabilityCalculatedMsg: Label 'Event %1 profitability calculated:\Revenue: %2\Costs: %3\Profit: %4', Comment = '%1 = Event Name, %2 = Total Revenue, %3 = Total Costs, %4 = Profitability';
    begin
        if EventContract."Contract No." = '' then begin
            ProfitErrInfo.Title := 'Event Contract Number Required';
            ProfitErrInfo.Message := EventContractNoMustBeSpecifiedErr;
            ProfitErrInfo.AddNavigationAction('View Event');
            ProfitErrInfo.AddAction('Edit Contract', Codeunit::"Event Supply Planner", 'CalculateProfitability');
            Error(ProfitErrInfo);
        end;

        // Calculate total revenue from deliveries
        TotalRevenue := 0;
        EventDelivery.SetRange("Contract No.", EventContract."Contract No.");
        EventDelivery.SetLoadFields("Line Amount");
        if EventDelivery.FindSet() then
            repeat
                TotalRevenue += EventDelivery."Line Amount";
            until EventDelivery.Next() = 0;

        // Calculate total costs (simplified - in production would include all cost components)
        TotalCosts := CalculateEventCosts(EventContract);

        // Calculate profitability
        Profitability := TotalRevenue - TotalCosts;

        // Update contract
        EventContract."Actual Revenue" := TotalRevenue;
        EventContract."Total Costs" := TotalCosts;
        EventContract.Profitability := Profitability;
        EventContract.Modify(true);

        Message(ProfitabilityCalculatedMsg,
            EventContract."Event Name",
            TotalRevenue,
            TotalCosts,
            Profitability);
    end;

    /// <summary>
    /// Reconciles post-event actuals with contracted amounts.
    /// </summary>
    procedure ReconcilePostEvent(var EventContract: Record "Event Supply Contract"; ActualDelivered: Integer; ActualReturned: Integer; BreakageCount: Integer)
    var
        EventReconciledMsg: Label 'Event %1 reconciled: Delivered=%2, Returned=%3, Breakage=%4', Comment = '%1 = Event Name, %2 = Delivered Count, %3 = Returned Count, %4 = Breakage Count';
    begin
        EventContract."Total Barrels Delivered" := ActualDelivered;
        EventContract."Total Barrels Returned" := ActualReturned;
        EventContract."Breakage Count" := BreakageCount;

        // Update status to settled
        EventContract.Status := EventContract.Status::Settled;
        EventContract.Modify(true);

        // Calculate profitability
        CalculateProfitability(EventContract);

        Message(EventReconciledMsg,
            EventContract."Event Name",
            ActualDelivered,
            ActualReturned,
            BreakageCount);
    end;

    local procedure CreateDeliveryLine(var EventDelivery: Record "Event Supply Delivery"; DeliveryNo: Code[20]; ContractNo: Code[20]; LineNo: Integer; ItemNo: Code[20]; ItemDesc: Text[100]; Quantity: Integer; DeliveryDate: Date)
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateEventDelivery(ContractNo, DeliveryDate, IsHandled);
        if IsHandled then
            exit;

        EventDelivery.Init();
        EventDelivery."Delivery No." := DeliveryNo;
        EventDelivery."Contract No." := ContractNo;
        EventDelivery."Line No." := LineNo;
        EventDelivery."Item No." := ItemNo;
        EventDelivery."Item Description" := ItemDesc;
        EventDelivery."Quantity Contracted" := Quantity;
        EventDelivery."Delivery Date" := DeliveryDate;
        EventDelivery."Delivery Status" := EventDelivery."Delivery Status"::Planned;
        EventDelivery."Unit Price" := GetDefaultUnitPrice();
        EventDelivery."Line Amount" := Quantity * EventDelivery."Unit Price";
        EventDelivery.Insert(true);

        IntEvents.OnAfterCreateEventDelivery(EventDelivery);
    end;

    local procedure GetStagingDays(EventType: Enum "Event Type"): Integer
    var
        EventOrchestrationSetup: Record "Event Orchestration Setup";
    begin
        EventOrchestrationSetup.GetRecordOnce();
        case EventType of
            EventType::Tournament:
                exit(EventOrchestrationSetup."Tournament Staging Days");
            EventType::Festival,
            EventType::Celebration:
                exit(EventOrchestrationSetup."Festival Staging Days");
            EventType::Diplomatic:
                exit(EventOrchestrationSetup."Diplomatic Staging Days");
            else
                exit(EventOrchestrationSetup."Default Staging Days");
        end;
    end;

    local procedure CalculateEventCosts(EventContract: Record "Event Supply Contract"): Decimal
    var
        EventOrchestrationSetup: Record "Event Orchestration Setup";
        TotalCosts: Decimal;
    begin
        EventOrchestrationSetup.GetRecordOnce();
        TotalCosts := 0;
        // Transport costs
        TotalCosts += EventContract."Total Barrels Delivered" * EventOrchestrationSetup."Transport Cost per Barrel";
        // Breakage costs
        TotalCosts += EventContract."Breakage Count" * EventOrchestrationSetup."Breakage Cost per Barrel";
        // Staging costs
        TotalCosts += EventContract."Staging Required Days" * EventOrchestrationSetup."Staging Cost per Day";
        exit(TotalCosts);
    end;

    local procedure GetDefaultUnitPrice(): Decimal
    var
        EventOrchestrationSetup: Record "Event Orchestration Setup";
    begin
        EventOrchestrationSetup.GetRecordOnce();
        exit(EventOrchestrationSetup."Default Unit Price");
    end;
}
