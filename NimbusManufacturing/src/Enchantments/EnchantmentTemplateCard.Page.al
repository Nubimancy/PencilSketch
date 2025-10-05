namespace Nimbus.Manufacturing.Enchantments;

using Nimbus.Manufacturing.Enchantments;

page 83011 EnchantmentTemplateCard
{
    Caption = 'Enchantment Template Card';
    PageType = Card;
    SourceTable = EnchantmentTemplate;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                    MultiLine = true;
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
            }
            group(Requirements)
            {
                Caption = 'Requirements';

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
                field(MinimumCrafterSkillLevel; Rec.MinimumCrafterSkillLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum crafter skill level (0-10).';
                }
                field(EstimatedDurationHours; Rec.EstimatedDurationHours)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated duration in hours.';
                }
                field(MagicalEnergyRequired; Rec.MagicalEnergyRequired)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical energy required.';
                }
            }
            group(Conditions)
            {
                Caption = 'Optimal Conditions';

                field(OptimalMoonPhase; Rec.OptimalMoonPhase)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the optimal moon phase.';
                }
                field(TimeOfDayRequirement; Rec.TimeOfDayRequirement)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time of day requirement.';
                }
                field(EnvironmentalConditions; Rec.EnvironmentalConditions)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the environmental conditions.';
                    MultiLine = true;
                }
            }
            group(Production)
            {
                Caption = 'Production Links';

                field(ProductionBOMNo; Rec.ProductionBOMNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the production BOM number.';
                }
                field(RoutingNo; Rec.RoutingNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the routing number.';
                }
            }
            group(Risk)
            {
                Caption = 'Risk Assessment';

                field(SuccessRate; Rec.SuccessRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the success rate percentage.';
                }
                field(RiskFactors; Rec.RiskFactors)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the risk factors.';
                    MultiLine = true;
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the template is blocked.';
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
