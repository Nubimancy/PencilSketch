namespace Nubimancy.PortalShop.Gateway;

page 61001 "Gateway Maintenance Planner"
{
    Caption = 'Gateway Maintenance Planner';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Portal Gateway";
    AboutTitle = 'Plan portal gateway maintenance';
    AboutText = 'Manage portal gateway maintenance schedules, monitor transfer capacity utilization, track operational costs, and coordinate portal mage assignments for gateway upkeep and repairs.';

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
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ApplicationArea = All;
                }
                field("Status"; Rec."Status")
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                }
                field("Connected Gateway Code"; Rec."Connected Gateway Code")
                {
                    Caption = 'Connected Gateway Code';
                    ApplicationArea = All;
                }
                field("Operational Since"; Rec."Operational Since")
                {
                    Caption = 'Operational Since';
                    ApplicationArea = All;
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';
                field("Max Transfers Per Hour"; Rec."Max Transfers Per Hour")
                {
                    Caption = 'Max Transfers Per Hour';
                    ApplicationArea = All;
                }
                field("Current Hour Transfers"; Rec."Current Hour Transfers")
                {
                    Caption = 'Current Hour Transfers';
                    ApplicationArea = All;
                }
                field("Total Transfers"; Rec."Total Transfers")
                {
                    Caption = 'Total Transfers';
                    ApplicationArea = All;
                }
            }
            group(Maintenance)
            {
                Caption = 'Maintenance';
                field("Last Maintenance Date"; Rec."Last Maintenance Date")
                {
                    Caption = 'Last Maintenance Date';
                    ApplicationArea = All;
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    Caption = 'Next Maintenance Date';
                    ApplicationArea = All;
                }
                field("Portal Mage Code"; Rec."Portal Mage Code")
                {
                    Caption = 'Portal Mage Code';
                    ApplicationArea = All;
                }
            }
            group(Costs)
            {
                Caption = 'Costs';
                field("Base Transfer Cost"; Rec."Base Transfer Cost")
                {
                    Caption = 'Base Transfer Cost';
                    ApplicationArea = All;
                }
                field("Emergency Cost Multiplier"; Rec."Emergency Cost Multiplier")
                {
                    Caption = 'Emergency Cost Multiplier';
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
