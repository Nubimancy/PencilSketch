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
                    ToolTip = 'Specifies the unique entry number for this maintenance log.';
                    ApplicationArea = All;
                }
                field("Maintenance Date"; Rec."Maintenance Date")
                {
                    Caption = 'Maintenance Date';
                    ToolTip = 'Specifies the date the maintenance was performed or is scheduled.';
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies the description of the maintenance performed.';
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
                    ToolTip = 'Specifies whether this maintenance has been completed.';
                    ApplicationArea = All;
                }
                field("Cost"; Rec."Cost")
                {
                    Caption = 'Cost';
                    ToolTip = 'Specifies the cost of the maintenance.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
