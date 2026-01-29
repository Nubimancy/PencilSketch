namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.EnchantRefresh.CoreModel;

table 60012 "Refresh Order"
{
    Caption = 'Refresh Order';
    DataClassification = CustomerContent;
    DrillDownPageId = "Refresh Order Workspace";
    LookupPageId = "Refresh Order List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique number for this refresh order.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this refresh order.';
        }
        field(10; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer who requested this refresh.';
        }
        field(11; "Customer Name"; Text[100])
        {
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the name of the customer.';
        }
        field(15; "Service Item No."; Code[20])
        {
            Caption = 'Service Item No.';
            TableRelation = "Service Item"."No.";
            ToolTip = 'Specifies the service item to be refreshed.';
        }
        field(16; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the item being refreshed.';
        }
        field(20; "Enchantment Type Code"; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = "Enchantment Type".Code;
            ToolTip = 'Specifies the enchantment type on the item being refreshed.';
        }
        field(21; "Template Code"; Code[20])
        {
            Caption = 'Template Code';
            TableRelation = "Refresh Process Template".Code;
            ToolTip = 'Specifies the process template being followed for this refresh order.';
        }
        field(22; "Refresh Method"; Enum "Refresh Method")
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
        field(31; "Current Step No."; Integer)
        {
            Caption = 'Current Step No.';
            ToolTip = 'Specifies the current process step number.';
        }
        field(32; "Current Step Name"; Text[100])
        {
            Caption = 'Current Step Name';
            ToolTip = 'Specifies the name of the current process step.';
        }
        field(40; "Order Date"; Date)
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the date this refresh order was created.';
        }
        field(41; "Requested Completion Date"; Date)
        {
            Caption = 'Requested Completion Date';
            ToolTip = 'Specifies the date by which the client requests the refresh to be completed.';
        }
        field(42; "Estimated Completion Date"; Date)
        {
            Caption = 'Estimated Completion Date';
            ToolTip = 'Specifies the estimated completion date based on the process template.';
        }
        field(43; "Actual Completion Date"; Date)
        {
            Caption = 'Actual Completion Date';
            ToolTip = 'Specifies the actual date the refresh was completed.';
        }
        field(50; "Rush Processing"; Boolean)
        {
            Caption = 'Rush Processing';
            ToolTip = 'Specifies whether this order is flagged for rush processing.';
        }
        field(51; "Standard Price"; Decimal)
        {
            Caption = 'Standard Price';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the standard price for this refresh service.';
        }
        field(52; "Rush Premium Amount"; Decimal)
        {
            Caption = 'Rush Premium Amount';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the additional rush premium amount.';
        }
        field(53; "Total Price"; Decimal)
        {
            Caption = 'Total Price';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the total price including any rush premium.';
        }
        field(60; "Initial Effectiveness Pct"; Decimal)
        {
            Caption = 'Initial Effectiveness %';
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the effectiveness percentage measured at order intake.';
        }
        field(61; "Final Effectiveness Pct"; Decimal)
        {
            Caption = 'Final Effectiveness %';
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the effectiveness percentage measured after refresh completion.';
        }
        field(62; "Degradation Level"; Enum "Degradation Level")
        {
            Caption = 'Degradation Level';
            ToolTip = 'Specifies the degradation level at order intake.';
        }
        field(70; "Service Contract No."; Code[20])
        {
            Caption = 'Service Contract No.';
            TableRelation = "Service Contract Header"."Contract No.";
            ToolTip = 'Specifies the service contract this order is linked to, if any.';
        }
        field(80; "Assigned Resource"; Code[20])
        {
            Caption = 'Assigned Resource';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource assigned to perform this refresh.';
        }
        field(90; "Step Started DateTime"; DateTime)
        {
            Caption = 'Step Started DateTime';
            ToolTip = 'Specifies the date and time the current step was started.';
        }
        field(91; "Step Due DateTime"; DateTime)
        {
            Caption = 'Step Due DateTime';
            ToolTip = 'Specifies the date and time by which the current step must be completed.';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(CustomerKey; "Customer No.", "Order Date")
        {
        }
        key(StatusKey; Status, "Order Date")
        {
        }
        key(ContractKey; "Service Contract No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "Customer No.", Status)
        {
        }
        fieldgroup(Brick; "No.", Description, Status, "Current Step Name")
        {
        }
    }
}
