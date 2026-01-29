namespace Nubimancy.CoreFoundation.Trade;

page 80032 "Restriction Profile List"
{
    ApplicationArea = All;
    Caption = 'Restriction Profiles';
    PageType = List;
    SourceTable = "Restriction Profile";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the profile code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the profile description.';
                }
                field("Active Restrictions"; Rec."Active Restrictions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active restrictions.';
                }
            }
        }
    }
}
