namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.EnchantRefresh.CoreModel;
using Delyra.EnchantmentRefresh;

codeunit 60010 RefreshProcessEngine
{
    var
        StepExceededMaxDurationErr: Label 'Step "%1" has exceeded its maximum duration. Please review before proceeding.', Comment = '%1 = Step Name';
        TemplateDoesNotSupportRushMsg: Label 'Template "%1" does not support rush processing.', Comment = '%1 = Template Description';
        NoRushDurationsDefinedMsg: Label 'No rush durations defined for template "%1".', Comment = '%1 = Template Description';
        NotificationOrderMsg: Label 'Notification: Order %1 - %2', Comment = '%1 = Order No., %2 = Notification Message';

    /// Initializes a refresh order from the specified template.
    procedure InitializeFromTemplate(var RefreshOrder: Record RefreshOrder; TemplateCode: Code[20])
    var
        Template: Record RefreshProcessTemplate;
        Step: Record RefreshProcessStep;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeCreateOrderFromTemplate(TemplateCode, RefreshOrder."Item No.", IsHandled);
        if IsHandled then
            exit;

        Template.Get(TemplateCode);
        RefreshOrder."Template Code" := TemplateCode;
        RefreshOrder."Refresh Method" := Template."Refresh Method";

        Step.SetRange("Template Code", TemplateCode);
        Step.SetCurrentKey("Template Code", "Step No.");
        Step.SetLoadFields("Step No.", "Step Name");
        if Step.FindFirst() then begin
            RefreshOrder."Current Step No." := Step."Step No.";
            RefreshOrder."Current Step Name" := Step."Step Name";
        end;

        if RefreshOrder."Rush Processing" then
            RefreshOrder."Estimated Completion Date" := RefreshOrder."Order Date" + Template."Rush Duration (Days)"
        else
            RefreshOrder."Estimated Completion Date" := RefreshOrder."Order Date" + Template."Estimated Duration (Days)";

        RefreshOrder.Modify(true);

        IntEvents.OnAfterCreateOrderFromTemplate(RefreshOrder);
    end;

    /// Advances the refresh order to the next step in the process template.
    /// Returns true if the order was advanced, false if already at the last step.
    procedure AdvanceToNextStep(var RefreshOrder: Record RefreshOrder): Boolean
    var
        CurrentStep: Record RefreshProcessStep;
        NextStep: Record RefreshProcessStep;
    begin
        if RefreshOrder.Status = RefreshOrder.Status::Completed then
            exit(false);
        if RefreshOrder.Status = RefreshOrder.Status::Cancelled then
            exit(false);

        // Validate current step timing
        if not ValidateStepTiming(RefreshOrder) then
            exit(false);

        // Find next step
        NextStep.SetRange("Template Code", RefreshOrder."Template Code");
        NextStep.SetFilter("Step No.", '>%1', RefreshOrder."Current Step No.");
        NextStep.SetCurrentKey("Template Code", "Step No.");
        NextStep.SetLoadFields("Step No.", "Step Name");
        if not NextStep.FindFirst() then begin
            // No more steps - complete the order
            CompleteOrder(RefreshOrder);
            exit(true);
        end;

        // Check if current step requires client approval
        if CurrentStep.Get(RefreshOrder."Template Code", RefreshOrder."Current Step No.") then
            if CurrentStep."Requires Client Approval" then begin
                RefreshOrder.Status := RefreshOrder.Status::"Pending Approval";
                RefreshOrder.Modify(true);
                if CurrentStep."Send Notification" then
                    SendStepNotification(RefreshOrder, CurrentStep);
                exit(false);
            end;

        // Advance to next step
        RefreshOrder."Current Step No." := NextStep."Step No.";
        RefreshOrder."Current Step Name" := NextStep."Step Name";
        RefreshOrder.Status := RefreshOrder.Status::"In Progress";
        RefreshOrder."Step Started DateTime" := CurrentDateTime();

        if RefreshOrder."Rush Processing" then
            RefreshOrder."Step Due DateTime" := CurrentDateTime() + (Round(NextStep."Rush Duration (Hours)" * 3600000, 1))
        else
            RefreshOrder."Step Due DateTime" := CurrentDateTime() + (Round(NextStep."Estimated Duration (Hours)" * 3600000, 1));

        RefreshOrder.Modify(true);

        // Send notification if configured
        if NextStep."Send Notification" then
            SendStepNotification(RefreshOrder, NextStep);

        exit(true);
    end;

    /// Validates that the current step has not exceeded its maximum duration.
    procedure ValidateStepTiming(RefreshOrder: Record RefreshOrder): Boolean
    var
        Step: Record RefreshProcessStep;
        ErrorInfo: ErrorInfo;
    begin
        if not Step.Get(RefreshOrder."Template Code", RefreshOrder."Current Step No.") then
            exit(true);

        if Step."Max Duration (Hours)" = 0 then
            exit(true);

        if RefreshOrder."Step Due DateTime" = 0DT then
            exit(true);

        if CurrentDateTime() > RefreshOrder."Step Due DateTime" then begin
            ErrorInfo.Title := 'Step Duration Exceeded';
            ErrorInfo.Message := StrSubstNo(StepExceededMaxDurationErr, Step."Step Name");
            ErrorInfo.AddAction('Edit Refresh Order', Codeunit::"Refresh Process Engine", 'EditRefreshOrder');
            ErrorInfo.AddAction('View Details', Codeunit::"Refresh Process Engine", 'ViewStepDetails');
            Error(ErrorInfo);
        end;

        exit(true);
    end;

    /// Completes the refresh order and updates related records.
    procedure CompleteOrder(var RefreshOrder: Record RefreshOrder)
    var
        IntEvents: Codeunit IntegrationEvents;
    begin
        RefreshOrder.Status := RefreshOrder.Status::Completed;
        RefreshOrder."Actual Completion Date" := Today();
        RefreshOrder."Current Step Name" := 'Completed';
        RefreshOrder.Modify(true);

        UpdateServiceItemAfterRefresh(RefreshOrder);
        UpdateContractAfterRefresh(RefreshOrder);

        IntEvents.OnAfterCompleteOrder(RefreshOrder);
    end;

    /// Calculates the total price including rush premium if applicable.
    procedure CalculatePrice(var RefreshOrder: Record RefreshOrder)
    var
        Template: Record RefreshProcessTemplate;
    begin
        RefreshOrder."Rush Premium Amount" := 0;
        RefreshOrder."Total Price" := RefreshOrder."Standard Price";

        if RefreshOrder."Rush Processing" then
            if Template.Get(RefreshOrder."Template Code") then begin
                RefreshOrder."Rush Premium Amount" :=
                    RefreshOrder."Standard Price" * (Template."Rush Premium Multiplier" - 1);
                RefreshOrder."Total Price" :=
                    RefreshOrder."Standard Price" * Template."Rush Premium Multiplier";
            end;

        RefreshOrder.Modify(true);
    end;

    /// Validates whether rush processing is feasible for the given order.
    procedure ValidateRushFeasibility(RefreshOrder: Record RefreshOrder): Boolean
    var
        Template: Record RefreshProcessTemplate;
        Step: Record RefreshProcessStep;
    begin
        if not Template.Get(RefreshOrder."Template Code") then
            exit(false);

        if not Template."Rush Capable" then begin
            Message(TemplateDoesNotSupportRushMsg, Template.Description);
            exit(false);
        end;

        // Check if any step has minimum duration constraints
        Step.SetRange("Template Code", RefreshOrder."Template Code");
        Step.SetFilter("Rush Duration (Hours)", '>0');
        if Step.IsEmpty() then begin
            Message(NoRushDurationsDefinedMsg, Template.Description);
            exit(false);
        end;

        exit(true);
    end;

    /// Determines the recommended refresh method based on degradation level.
    procedure GetRecommendedMethod(EnchantTypeCode: Code[20]; EffectivenessPct: Decimal): Enum "Refresh Method"
    var
        EnchantType: Record "Enchantment Type";
        DegLevel: Enum "Degradation Level";
    begin
        if not EnchantType.Get(EnchantTypeCode) then
            exit("Refresh Method"::" ");

        DegLevel := EnchantType.GetDegradationLevel(EffectivenessPct);

        case DegLevel of
            "Degradation Level"::Full,
            "Degradation Level"::Moderate:
                exit(EnchantType."Default Refresh Method");
            "Degradation Level"::Low:
                exit("Refresh Method"::EnhancedRefresh);
            "Degradation Level"::Critical,
            "Degradation Level"::Failed:
                exit(EnchantType."Critical Refresh Method");
            else
                exit(EnchantType."Default Refresh Method");
        end;
    end;

    local procedure UpdateServiceItemAfterRefresh(RefreshOrder: Record RefreshOrder)
    var
        ServiceItem: Record "Service Item";
    begin
        if RefreshOrder."Service Item No." = '' then
            exit;
        if not ServiceItem.Get(RefreshOrder."Service Item No.") then
            exit;

        ServiceItem."Last Refresh Date" := Today();
        ServiceItem."Current Effectiveness Pct" := RefreshOrder."Final Effectiveness Pct";
        ServiceItem."Enchantment Date" := Today();
        ServiceItem."Total Refreshes" += 1;
        ServiceItem.Modify(true);
    end;

    local procedure UpdateContractAfterRefresh(RefreshOrder: Record RefreshOrder)
    var
        ContractHeader: Record "Service Contract Header";
    begin
        if RefreshOrder."Service Contract No." = '' then
            exit;
        if not ContractHeader.Get(ContractHeader."Contract Type"::"Service Contract", RefreshOrder."Service Contract No.") then
            exit;

        ContractHeader."Last Refresh Date" := Today();
        ContractHeader."Total Refreshes Completed" += 1;
        if ContractHeader."Refresh Frequency (Days)" > 0 then
            ContractHeader."Next Scheduled Refresh" := Today() + ContractHeader."Refresh Frequency (Days)";
        ContractHeader.Modify(true);
    end;

    local procedure SendStepNotification(RefreshOrder: Record RefreshOrder; Step: Record RefreshProcessStep)
    begin
        // Integration point: Uses Nimbus Core Communication Hub
        // Sends milestone notification to client
        Message(NotificationOrderMsg, RefreshOrder."No.", Step."Notification Message");
    end;
}
