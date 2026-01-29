namespace Nubimancy.Supply.Logistics;

page 81022 "Shipment Line List"
{
    Caption = 'Shipment Lines';
    PageType = ListPart;
    SourceTable = "Shipment Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number for this shipment line.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number being shipped on this line.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the item being shipped.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the item being shipped.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of measure for the item being shipped.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the weight of this shipment line.';
                }
                field("Line Cost"; Rec."Line Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost for this shipment line.';
                }
            }
        }
    }
}
