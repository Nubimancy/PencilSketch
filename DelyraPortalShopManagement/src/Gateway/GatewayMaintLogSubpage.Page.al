namespace Nubimancy.PortalShop.Gateway;

page 61002 "Gateway Maint. Log Subpage"
{
    Caption = 'Gateway Maintenance Log';
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = "Gateway Maintenance Log";

    layout
    {
        area(Content)
        {
            repeater(Logs)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = All;
                }
                field("Maintenance Date"; Rec."Maintenance Date")
                {
                    Caption = 'Maintenance Date';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                }
                field("Portal Mage Code"; Rec."Portal Mage Code")
                {
                    Caption = 'Portal Mage Code';
                    ToolTip = 'Specifies the portal mage who performed this maintenance.';
                    ApplicationArea = All;
                }
                field("Completed"; Rec."Completed")
                {
                    Caption = 'Completed';
                    ApplicationArea = All;
                }
                field("Cost"; Rec."Cost")
                {
                    Caption = 'Cost';
                    ApplicationArea = All;
                }
            }
        }
    }
}
