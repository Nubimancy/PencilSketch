namespace Nubimancy.PatronAuction.Sustainability;

page 57010 "Sustainability Quota Management"
{
    Caption = 'Sustainability Quota Management';
    PageType = List;
    AboutTitle = 'About Sustainability Quotas';
    AboutText = 'Define and monitor harvesting quotas by species and component type to prevent over-harvesting. Tracks quota limits, quantities harvested, conservation priorities, and prohibited species to ensure sustainable practices.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Harvesting Quota";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                }
                field("Species Name"; Rec."Species Name")
                {
                    ApplicationArea = All;
                }
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of component harvested.';
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    ApplicationArea = All;
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                }
                field("Quota Limit"; Rec."Quota Limit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum quantity allowed for harvesting.';
                }
                field("Quantity Harvested"; Rec."Quantity Harvested")
                {
                    ApplicationArea = All;
                }
                field("Quota Status"; Rec."Quota Status")
                {
                    ApplicationArea = All;
                }
                field("Conservation Priority"; Rec."Conservation Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation priority level.';
                }
                field(Prohibited; Rec.Prohibited)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether harvesting is completely prohibited.';
                }
            }
        }
    }
}
