namespace Nimbus.Manufacturing.Quality;

using Nimbus.Manufacturing.Quality;

page 83021 QualityInspectionCard
{
    Caption = 'Quality Inspection Card';
    PageType = Card;
    SourceTable = QualityInspectionResult;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(InspectionNo; Rec.InspectionNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inspection number.';
                }
                field(ProductionOrderNo; Rec.ProductionOrderNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the production order number.';
                }
                field(ItemNo; Rec.ItemNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field(InspectionDateTime; Rec.InspectionDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inspection date and time.';
                }
                field(InspectorResourceNo; Rec.InspectorResourceNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inspector resource number.';
                }
                field(InspectorName; Rec.InspectorName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the inspector name.';
                }
            }
            group(Measurements)
            {
                Caption = 'Magical Measurements';

                field(MagicalPotencyMeasured; Rec.MagicalPotencyMeasured)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measured magical potency.';
                }
                field(TargetPotency; Rec.TargetPotency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target potency.';
                }
                field(PotencyVariance; Rec.PotencyVariance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the potency variance from target.';
                }
                field(StabilityRating; Rec.StabilityRating)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the stability rating (0-10).';
                }
                field(ResonanceQuality; Rec.ResonanceQuality)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resonance quality (0-10).';
                }
                field(AuraIntegrity; Rec.AuraIntegrity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the aura integrity (0-10).';
                }
            }
            group(Results)
            {
                Caption = 'Inspection Results';

                field(OverallQualityGrade; Rec.OverallQualityGrade)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall quality grade.';
                }
                field(PassedInspection; Rec.PassedInspection)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item passed inspection.';
                }
                field(DefectsFound; Rec.DefectsFound)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any defects found.';
                    MultiLine = true;
                }
                field(RecommendedActions; Rec.RecommendedActions)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies recommended actions.';
                    MultiLine = true;
                }
                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional notes.';
                    MultiLine = true;
                }
            }
            group(Disposition)
            {
                Caption = 'Disposition';

                field(ReworkRequired; Rec.ReworkRequired)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if rework is required.';
                }
                field(ScrapRecommended; Rec.ScrapRecommended)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if scrap is recommended.';
                }
            }
            group(Status)
            {
                Caption = 'Status';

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
