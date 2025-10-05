namespace Nimbus.Manufacturing.Enchantments;

using Nimbus.Manufacturing.Enchantments;

page 83010 EnchantmentTemplateList
{
    Caption = 'Enchantment Templates';
    PageType = List;
    SourceTable = EnchantmentTemplate;
    CardPageId = EnchantmentTemplateCard;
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
                    ToolTip = 'Specifies the template number.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the template name.';
                }
                field(EnchantmentType; Rec.EnchantmentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type.';
                }
                field(MagicalSchool; Rec.MagicalSchool)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical school.';
                }
                field(DifficultyLevel; Rec.DifficultyLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difficulty level (0-10).';
                }
                field(TargetPotency; Rec.TargetPotency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target potency (0-10).';
                }
                field(SuccessRate; Rec.SuccessRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the success rate percentage.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the template is blocked.';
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
