namespace Nubimancy.PortalShop.Gateway;

page 61001 "Gateway Maintenance Planner"
{
    Caption = 'Gateway Maintenance Planner';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Portal Gateway";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec."Code")
                {
                    Caption = 'Code';
                    ToolTip = 'Specifies the unique code for the portal gateway.';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the portal gateway.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location where this portal gateway is installed.';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current operational status of the gateway.';
                    ApplicationArea = All;
                }
                field("Connected Gateway Code"; Rec."Connected Gateway Code")
                {
                    Caption = 'Connected Gateway Code';
                    ToolTip = 'Specifies the default connected gateway for direct transfers.';
                    ApplicationArea = All;
                }
                field("Operational Since"; Rec."Operational Since")
                {
                    Caption = 'Operational Since';
                    ToolTip = 'Specifies the date this gateway became operational.';
                    ApplicationArea = All;
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';
                field("Max Transfers Per Hour"; Rec."Max Transfers Per Hour")
                {
                    Caption = 'Max Transfers Per Hour';
                    ToolTip = 'Specifies the maximum number of transfers this gateway can handle per hour.';
                    ApplicationArea = All;
                }
                field("Current Hour Transfers"; Rec."Current Hour Transfers")
                {
                    Caption = 'Current Hour Transfers';
                    ToolTip = 'Specifies the number of transfers scheduled in the current hour.';
                    ApplicationArea = All;
                }
                field("Total Transfers"; Rec."Total Transfers")
                {
                    Caption = 'Total Transfers';
                    ToolTip = 'Specifies the total number of transfers processed by this gateway.';
                    ApplicationArea = All;
                }
            }
            group(Maintenance)
            {
                Caption = 'Maintenance';
                field("Last Maintenance Date"; Rec."Last Maintenance Date")
                {
                    Caption = 'Last Maintenance Date';
                    ToolTip = 'Specifies the date of the last maintenance performed on this gateway.';
                    ApplicationArea = All;
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    Caption = 'Next Maintenance Date';
                    ToolTip = 'Specifies the scheduled date for the next maintenance.';
                    ApplicationArea = All;
                }
                field("Portal Mage Code"; Rec."Portal Mage Code")
                {
                    Caption = 'Portal Mage Code';
                    ToolTip = 'Specifies the portal mage assigned to this gateway.';
                    ApplicationArea = All;
                }
            }
            group(Costs)
            {
                Caption = 'Costs';
                field("Base Transfer Cost"; Rec."Base Transfer Cost")
                {
                    Caption = 'Base Transfer Cost';
                    ToolTip = 'Specifies the base cost for a single transfer through this gateway.';
                    ApplicationArea = All;
                }
                field("Emergency Cost Multiplier"; Rec."Emergency Cost Multiplier")
                {
                    Caption = 'Emergency Cost Multiplier';
                    ToolTip = 'Specifies the cost multiplier applied for emergency transfers.';
                    ApplicationArea = All;
                }
            }
        }
        area(FactBoxes)
        {
            part(MaintenanceLogs; "Gateway Maint. Log Subpage")
            {
                Caption = 'Maintenance History';
                ApplicationArea = All;
                SubPageLink = "Gateway Code" = field("Code");
            }
        }
    }
}
