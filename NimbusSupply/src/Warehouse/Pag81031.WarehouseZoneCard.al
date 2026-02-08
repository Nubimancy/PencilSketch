namespace Nubimancy.Supply.Warehouse;

page 81031 "Warehouse Zone Card"
{
    Caption = 'Warehouse Zone Card';
    PageType = Card;
    AboutTitle = 'About Warehouse Zone';
    AboutText = 'View and edit detailed information for a warehouse zone. Configure zone type, capacity, temperature control, and shared facility settings. Navigate related records using the navigation pane.';
    SourceTable = "Warehouse Zone";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
            }
            group(Capacity)
            {
                Caption = 'Capacity';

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
            }
            group(SharedFacility)
            {
                Caption = 'Shared Facility';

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
