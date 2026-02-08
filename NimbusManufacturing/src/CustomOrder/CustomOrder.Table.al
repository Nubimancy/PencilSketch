namespace Nubimancy.Manufacturing.CustomOrder;

using Nubimancy.Manufacturing.Production;

table 83040 CustomOrder
{
    Caption = 'Custom Order';
    DataClassification = CustomerContent;
    LookupPageId = "Custom Order List";
    DrillDownPageId = "Custom Order List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique identifier for the custom order.';
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the custom order.';
            DataClassification = CustomerContent;
        }
        field(10; CustomerNo.; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the customer number for this custom order.';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";

            trigger OnValidate()
            begin
                CalcFields("Customer Name");
            end;
        }
        field(11; CustomerName; Text[100])
        {
            Caption = 'Customer Name';
            ToolTip = 'Specifies the name of the customer.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
        }
        field(20; OrderStatus; Enum "Custom Order Status")
        {
            Caption = 'Order Status';
            ToolTip = 'Specifies the current status of the custom order.';
            DataClassification = CustomerContent;
        }
        field(30; OrderDate; Date)
        {
            Caption = 'Order Date';
            ToolTip = 'Specifies the date when the order was placed.';
            DataClassification = CustomerContent;
        }
        field(31; RequestedDeliveryDate; Date)
        {
            Caption = 'Requested Delivery Date';
            ToolTip = 'Specifies the delivery date requested by the customer.';
            DataClassification = CustomerContent;
        }
        field(40; EstimatedCost; Decimal)
        {
            Caption = 'Estimated Cost';
            ToolTip = 'Specifies the estimated cost to produce this custom order.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(41; QuotedPrice; Decimal)
        {
            Caption = 'Quoted Price';
            ToolTip = 'Specifies the price quoted to the customer for this order.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(50; DepositAmount; Decimal)
        {
            Caption = 'Deposit Amount';
            ToolTip = 'Specifies the deposit amount required for this order.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(51; DepositReceived; Boolean)
        {
            Caption = 'Deposit Received';
            ToolTip = 'Specifies whether the deposit has been received from the customer.';
            DataClassification = CustomerContent;
        }
        field(60; ProductionOrderNo.; Code[20])
        {
            Caption = 'Production Order No.';
            ToolTip = 'Specifies the production order number linked to this custom order.';
            DataClassification = CustomerContent;
            TableRelation = "Production Order"."No." where(Status = const(Released));
        }
        field(70; ApprovalStatus; Option)
        {
            Caption = 'Approval Status';
            ToolTip = 'Specifies the approval status of the custom order.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Pending,Approved,Rejected;
            OptionCaption = ' ,Pending,Approved,Rejected';
        }
        field(100; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes or comments for this custom order.';
            DataClassification = CustomerContent;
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
        key(StatusKey; "Order Status", "Order Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, "Order Status")
        {
        }
    }

    trigger OnInsert()
    begin
        if "Order Date" = 0D then
            "Order Date" := Today;
    end;
}
