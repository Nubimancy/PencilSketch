namespace Nimbus.Manufacturing.Skills;

using Nimbus.Manufacturing.Skills;

page 83031 CraftingSkillRegistryCard
{
    Caption = 'Crafting Skill Registry Card';
    PageType = Card;
    SourceTable = CraftingSkillRegistry;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
            }
            group(Skills)
            {
                Caption = 'Skills & Certification';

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
                field(YearsOfExperience; Rec.YearsOfExperience)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the years of experience.';
                }
                field(SpecializationArea; Rec.SpecializationArea)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specialization area.';
                }
                field(MaxComplexityLevel; Rec.MaxComplexityLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum complexity level (0-10).';
                }
            }
            group(Apprenticeship)
            {
                Caption = 'Apprenticeship';

                field(MasterCrafterNo; Rec.MasterCrafterNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the master crafter resource number.';
                }
                field(ApprenticeshipStartDate; Rec.ApprenticeshipStartDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the apprenticeship start date.';
                }
                field(ApprenticeshipEndDate; Rec.ApprenticeshipEndDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the apprenticeship end date.';
                }
            }
            group(Performance)
            {
                Caption = 'Performance Metrics';

                field(SuccessfulEnchantments; Rec.SuccessfulEnchantments)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of successful enchantments.';
                }
                field(FailedEnchantments; Rec.FailedEnchantments)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of failed enchantments.';
                }
                field(SuccessRate; Rec.SuccessRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the success rate percentage.';
                }
            }
            group(Training)
            {
                Caption = 'Training & Development';

                field(LastTrainingDate; Rec.LastTrainingDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last training date.';
                }
                field(NextCertificationDate; Rec.NextCertificationDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next certification date.';
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes.';
                    MultiLine = true;
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the skill is active.';
                }
                field(LastModifiedDateTime; Rec.LastModifiedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the record was last modified.';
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
