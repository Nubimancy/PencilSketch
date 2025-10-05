namespace Nimbus.CoreFoundation.Commerce.Restrictions;

/// <summary>
/// List page for Trade Restrictions
/// </summary>
page 80032 TradeRestrictionList
{
    Caption = 'Trade Restrictions';
    PageType = List;
    SourceTable = TradeRestriction;
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(CommerceRulesCode; Rec.CommerceRulesCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the commerce rules code.';
                }
                field(LineNo; Rec.LineNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number.';
                }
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
