namespace Nimbus.CoreFoundation.Commerce.Restrictions;

/// <summary>
/// Subpage for Trade Restrictions
/// </summary>
page 80033 TradeRestrictionSubpage
{
    Caption = 'Trade Restrictions';
    PageType = ListPart;
    SourceTable = TradeRestriction;
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(RestrictionType; Rec.RestrictionType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the restriction type.';
                }
                field(RestrictionDescription; Rec.RestrictionDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the restriction description.';
                }
                field(ItemCategoryFilter; Rec.ItemCategoryFilter)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category filter.';
                }
                field(QuantityLimit; Rec.QuantityLimit)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity limit.';
                }
                field(ValueLimit; Rec.ValueLimit)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value limit.';
                }
                field(EnforcementLevel; Rec.EnforcementLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enforcement level.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this restriction is active.';
                }
            }
        }
    }
}
