namespace Nubimancy.CoreFoundation.Trade;

page 80034 "Hero Ethical Restrictions"
{
    ApplicationArea = All;
    Caption = 'Hero Ethical Restrictions';
    PageType = List;
    SourceTable = "Hero Ethical Restriction";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Hero Code"; Rec."Hero Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hero.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category.';
                }
                field("Restriction Type"; Rec."Restriction Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the restriction type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ethical rationale.';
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
