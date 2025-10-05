namespace Nimbus.Manufacturing.Components;

using Nimbus.Manufacturing.Components;

page 83001 MagicalComponentSpecList
{
    Caption = 'Magical Component Specifications';
    PageType = List;
    SourceTable = MagicalComponentSpec;
    CardPageId = MagicalComponentSpecCard;
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specification number.';
                }
                field(ItemNo; Rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field(MagicalSchool; Rec.MagicalSchool)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical school.';
                }
                field(InherentPotency; Rec.InherentPotency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inherent potency (0-10).';
                }
                field(Rarity; Rec.Rarity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rarity level.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the specification is blocked.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
