namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.EnchantRefresh.CoreModel;
using Delyra.EnchantmentRefresh;

table 60012 RefreshOrder
{
    Caption = 'Refresh Order';
    DataClassification = CustomerContent;
    DrillDownPageId = RefreshOrderWorkspace;
    LookupPageId = RefreshOrderList;

    fields
    {
        field(1; No; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique number for this refresh order.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this refresh order.';
        }
        field(10; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer who requested this refresh.';
        }
        field(11; CustomerName; Text[100])
        {
            CalcFormula = lookup(Customer.Name where("No." = field(CustomerNo)));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the name of the customer.';
        }
        field(15; ServiceItemNo; Code[20])
        {
            Caption = 'Service Item No.';
            TableRelation = "Service Item"."No.";
            ToolTip = 'Specifies the service item to be refreshed.';
        }
        field(16; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the item being refreshed.';
        }
        field(20; EnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type on the item being refreshed.';
        }
        field(21; TemplateCode; Code[20])
        {
            Caption = 'Template Code';
            TableRelation = RefreshProcessTemplate.Code;
            ToolTip = 'Specifies the process template being followed for this refresh order.';
        }
        field(22; RefreshMethod; Enum RefreshMethod)
        {
            Caption = 'Refresh Method';
            ToolTip = 'Specifies the refresh method selected for this order.';
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,In Progress,Pending Approval,On Hold,Completed,Cancelled';
            OptionMembers = Open,"In Progress","Pending Approval","On Hold",Completed,Cancelled;
            ToolTip = 'Specifies the current status of this refresh order.';
        }
        field(31; CurrentStepNo; Integer)
        {
            Caption = 'Current Step No.';
            ToolTip = 'Specifies the current process step number.';
        }
        field(32; CurrentStepName; Text[100])
        {
            Caption = 'Current Step Name';
            ToolTip = 'Specifies the name of the current process step.';
        }
        field(40; OrderDate; Date)
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the date this refresh order was created.';
        }
        field(41; RequestedCompletionDate; Date)
        {
            Caption = 'Requested Completion Date';
            ToolTip = 'Specifies the date by which the client requests the refresh to be completed.';
        }
        field(42; EstimatedCompletionDate; Date)
        {
            Caption = 'Estimated Completion Date';
            ToolTip = 'Specifies the estimated completion date based on the process template.';
        }
        field(43; ActualCompletionDate; Date)
        {
            Caption = 'Actual Completion Date';
            ToolTip = 'Specifies the actual date the refresh was completed.';
        }
        field(50; RushProcessing; Boolean)
        {
            Caption = 'Rush Processing';
            ToolTip = 'Specifies whether this order is flagged for rush processing.';
        }
        field(51; StandardPrice; Decimal)
        {
            Caption = 'Standard Price';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the standard price for this refresh service.';
        }
        field(52; RushPremiumAmount; Decimal)
        {
            Caption = 'Rush Premium Amount';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the additional rush premium amount.';
        }
        field(53; TotalPrice; Decimal)
        {
            Caption = 'Total Price';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the total price including any rush premium.';
        }
        field(60; InitialEffectivenessPct; Decimal)
        {
            Caption = 'Initial Effectiveness %';
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the effectiveness percentage measured at order intake.';
        }
        field(61; FinalEffectivenessPct; Decimal)
        {
            Caption = 'Final Effectiveness %';
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the effectiveness percentage measured after refresh completion.';
        }
        field(62; DegradationLevel; Enum DegradationLevel)
        {
            Caption = 'Degradation Level';
            ToolTip = 'Specifies the degradation level at order intake.';
        }
        field(70; ServiceContractNo; Code[20])
        {
            Caption = 'Service Contract No.';
            TableRelation = "Service Contract Header"."Contract No.";
            ToolTip = 'Specifies the service contract this order is linked to, if any.';
        }
        field(80; AssignedResource; Code[20])
        {
            Caption = 'Assigned Resource';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource assigned to perform this refresh.';
        }
        field(90; StepStartedDateTime; DateTime)
        {
            Caption = 'Step Started DateTime';
            ToolTip = 'Specifies the date and time the current step was started.';
        }
        field(91; StepDueDateTime; DateTime)
        {
            Caption = 'Step Due DateTime';
            ToolTip = 'Specifies the date and time by which the current step must be completed.';
        }
    }

    keys
    {
        key(PK; No)
        {
            Clustered = true;
        }
        key(CustomerKey; CustomerNo, OrderDate)
        {
        }
        key(StatusKey; Status, OrderDate)
        {
        }
        key(ContractKey; ServiceContractNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; No, Description, CustomerNo, Status)
        {
        }
        fieldgroup(Brick; No, Description, Status, CurrentStepName)
        {
        }
    }

    /// Approves a refresh order (for high-value orders).
    procedure Approve(): Boolean
    var
        IntEvents: Codeunit IntegrationEvents;
        IsApproved: Boolean;
        IsHandled: Boolean;
    begin
        IsApproved := true;
        IntEvents.OnBeforeApproveOrder(Rec, IsApproved, IsHandled);
        if IsHandled then
            exit(IsApproved);

        // Default approval logic
        if IsApproved then begin
            Rec.Status := Rec.Status::"In Progress";
            Rec.Modify(true);
        end;

        exit(IsApproved);
    end;

    /// Applies step cost to the order.
    procedure ApplyStepCost(StepNo: Integer; var StepCost: Decimal)
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeApplyStepCost(Rec."No.", StepNo, StepCost, IsHandled);
        if IsHandled then
            exit;

        // Default: add step cost to total price
        Rec."Total Price" += StepCost;
        Rec.Modify(true);
    end;
}
