namespace Nimbus.Supply.ItemHandling;

/// <summary>
/// List page for Item Handling Requirements
/// </summary>
page 81001 ItemHandlingRequirementList
{
    Caption = 'Item Handling Requirements';
    PageType = List;
    SourceTable = ItemHandlingRequirement;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field(RequirementType; Rec.RequirementType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the handling requirement type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the handling requirement.';
                }
                field(Mandatory; Rec.Mandatory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this requirement is mandatory.';
                }
                field(HandlingCostPercentage; Rec.HandlingCostPercentage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the additional handling cost percentage.';
                }
            }
        }
    }
}
