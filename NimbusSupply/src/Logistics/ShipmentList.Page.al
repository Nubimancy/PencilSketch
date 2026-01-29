namespace Nubimancy.Supply.Logistics;

page 81020 "Shipment List"
{
    Caption = 'Shipment List';
    PageType = List;
    SourceTable = "Shipment Header";
    CardPageId = "Shipment Card";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for the shipment.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the shipment.';
                }
                field("Shipment Status"; Rec."Shipment Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the shipment.';
                }
                field("Route Code"; Rec."Route Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route code used for this shipment.';
                }
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location code where the shipment originates.';
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location code where the shipment is destined.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shipping agent responsible for this shipment.';
                }
                field("Planned Shipment Date"; Rec."Planned Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the planned date when the shipment is scheduled to depart.';
                }
                field("Expected Delivery Date"; Rec."Expected Delivery Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected date when the shipment will be delivered.';
                }
                field("Total Weight"; Rec."Total Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total weight of the shipment.';
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost of the shipment.';
                }
            }
        }
    }
}
