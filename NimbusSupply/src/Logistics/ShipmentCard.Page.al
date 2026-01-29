namespace Nubimancy.Supply.Logistics;

page 81021 "Shipment Card"
{
    Caption = 'Shipment Card';
    PageType = Card;
    SourceTable = "Shipment Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
            }
            group("Shipping Details")
            {
                Caption = 'Shipping Details';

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
                field("Actual Shipment Date"; Rec."Actual Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual date when the shipment departed.';
                }
                field("Expected Delivery Date"; Rec."Expected Delivery Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected date when the shipment will be delivered.';
                }
                field("Actual Delivery Date"; Rec."Actual Delivery Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual date when the shipment was delivered.';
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
            part(Lines; "Shipment Line List")
            {
                ApplicationArea = All;
                SubPageLink = "Shipment No." = field("No.");
            }
            part(Tracking; "Shipment Tracking Entries")
            {
                ApplicationArea = All;
                SubPageLink = "Shipment No." = field("No.");
            }
        }
    }
}
