namespace Nimbus.Manufacturing.Skills;

using Nimbus.Manufacturing.Skills;

page 83030 CraftingSkillRegistryList
{
    Caption = 'Crafting Skill Registry';
    PageType = List;
    SourceTable = CraftingSkillRegistry;
    CardPageId = CraftingSkillRegistryCard;
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ResourceNo; Rec.ResourceNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resource number.';
                }
                field(ResourceName; Rec.ResourceName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resource name.';
                }
                field(MagicalSchool; Rec.MagicalSchool)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical school.';
                }
                field(SkillLevel; Rec.SkillLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the skill level (0-10).';
                }
                field(CertificationLevel; Rec.CertificationLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification level.';
                }
                field(SpecializationArea; Rec.SpecializationArea)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specialization area.';
                }
                field(SuccessRate; Rec.SuccessRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the success rate percentage.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the skill is active.';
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
