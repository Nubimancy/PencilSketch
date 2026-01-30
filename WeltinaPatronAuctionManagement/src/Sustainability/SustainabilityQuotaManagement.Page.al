namespace Nubimancy.PatronAuction.Sustainability;

page 57010 "Sustainability Quota Management"
{
    Caption = 'Sustainability Quota Management';
    PageType = List;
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
                    ToolTip = 'Specifies the unique entry number for the quota.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species for which the quota applies.';
                }
                field("Species Name"; Rec."Species Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the species.';
                }
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of component harvested.';
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date of the quota period.';
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date of the quota period.';
                }
                field("Quota Limit"; Rec."Quota Limit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum quantity allowed for harvesting.';
                }
                field("Quantity Harvested"; Rec."Quantity Harvested")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity harvested in this period.';
                }
                field("Quota Status"; Rec."Quota Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current quota usage status.';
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
