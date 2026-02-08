namespace Nubimancy.EnchantRefresh.Process;

using Delyra.EnchantmentRefresh;

table 60011 RefreshProcessStep
{
    Caption = 'Refresh Process Step';
    DataClassification = CustomerContent;

    fields
    {
        field(1; TemplateCode; Code[20])
        {
            Caption = 'Template Code';
            TableRelation = RefreshProcessTemplate.Code;
            ToolTip = 'Specifies the template this step belongs to.';
        }
        field(2; StepNo; Integer)
        {
            Caption = 'Step No.';
            ToolTip = 'Specifies the sequence number of this step within the template.';
        }
        field(10; StepName; Text[100])
        {
            Caption = 'Step Name';
            ToolTip = 'Specifies the name of this process step (e.g., Assessment, Diagnosis, Refresh).';
        }
        field(11; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a detailed description of what this step involves.';
        }
        field(20; EstimatedDurationHours; Decimal)
        {
            Caption = 'Estimated Duration (Hours)';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            ToolTip = 'Specifies the estimated duration of this step in hours.';
        }
        field(21; MaxDurationHours; Decimal)
        {
            Caption = 'Max Duration (Hours)';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            ToolTip = 'Specifies the maximum allowed duration for this step before escalation.';
        }
        field(22; RushDurationHours; Decimal)
        {
            Caption = 'Rush Duration (Hours)';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            ToolTip = 'Specifies the duration of this step when rush processing is applied.';
        }
        field(30; RequiresClientApproval; Boolean)
        {
            Caption = 'Requires Client Approval';
            ToolTip = 'Specifies whether this step requires client approval before proceeding.';
        }
        field(31; SendNotification; Boolean)
        {
            Caption = 'Send Notification';
            ToolTip = 'Specifies whether a client notification is sent upon completing this step.';
        }
        field(32; NotificationMessage; Text[250])
        {
            Caption = 'Notification Message';
            ToolTip = 'Specifies the notification message template sent to the client.';
        }
        field(40; RequiresLunarAlignment; Boolean)
        {
            Caption = 'Requires Lunar Alignment';
            ToolTip = 'Specifies whether this step must be performed during a specific lunar phase.';
        }
        field(41; RequiredMoonPhase; Text[50])
        {
            Caption = 'Required Moon Phase';
            ToolTip = 'Specifies the required moon phase for this step (e.g., Full Moon Silvara).';
        }
        field(50; RequiresMaterials; Boolean)
        {
            Caption = 'Requires Materials';
            ToolTip = 'Specifies whether this step requires specific materials to be prepared.';
        }
        field(51; QualityCheckRequired; Boolean)
        {
            Caption = 'Quality Check Required';
            ToolTip = 'Specifies whether a quality check is required after completing this step.';
        }
    }

    keys
    {
        key(PK; TemplateCode, StepNo)
        {
            Clustered = true;
        }
    }

    /// Executes this process step.
    /// Placeholder for actual execution logic - extend via integration events.
    procedure Execute()
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeExecuteProcessStep(Rec, IsHandled);
        if IsHandled then
            exit;

        // Placeholder execution logic
        // Actual implementation should be provided via event subscribers

        IntEvents.OnAfterExecuteProcessStep(Rec);
    end;

    /// Validates quality gate for this step.
    procedure ValidateQualityGate(OrderNo: Code[20]): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        QualityPassed: Boolean;
        IsHandled: Boolean;
    begin
        QualityPassed := true;
        IntEvents.OnBeforeValidateQualityGate(OrderNo, Rec.StepNo, QualityPassed, IsHandled);
        if IsHandled then
            exit(QualityPassed);

        // Default: quality check passes if QualityCheckRequired is false
        if not Rec.QualityCheckRequired then
            exit(true);

        // Placeholder: implement actual quality check logic via events
        exit(QualityPassed);
    end;
}
