namespace Nubimancy.Supply.Warehouse;

page 81030 "Warehouse Zone List"
{
    Caption = 'Warehouse Zones';
    PageType = List;
    AboutTitle = 'About Warehouse Zones';
    AboutText = 'View and manage warehouse zones across locations. Use filters to find zones by location, zone type, temperature control, or shared facility status and drill down for details.';
    SourceTable = "Warehouse Zone";
    UsageCategory = Lists;
    ApplicationArea = All;
    CardPageId = "Warehouse Zone Card";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the warehouse zone.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location code where this warehouse zone is located.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the warehouse zone.';
                }
                field("Zone Type"; Rec."Zone Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of warehouse zone (e.g., Receiving, Storage, Picking, Shipping, Climate Controlled).';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum capacity of the warehouse zone.';
                }
                field("Current Utilization"; Rec."Current Utilization")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current utilization level of the warehouse zone.';
                }
                field("Temperature Controlled"; Rec."Temperature Controlled")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the warehouse zone is temperature controlled.';
                }
                field("Shared Facility"; Rec."Shared Facility")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this warehouse zone is part of a shared facility (e.g., Bran-Thorin shared warehouses).';
                }
                field("Cost Allocation Pct"; Rec."Cost Allocation Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost allocation percentage for shared facilities.';
                }
            }
        }
    }
}
