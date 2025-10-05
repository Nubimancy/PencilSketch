namespace Nimbus.Manufacturing.Quality;

using Nimbus.Manufacturing.Quality;

page 83020 QualityInspectionList
{
    Caption = 'Quality Inspection Results';
    PageType = List;
    SourceTable = QualityInspectionResult;
    CardPageId = QualityInspectionCard;
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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
                field(MagicalPotencyMeasured; Rec.MagicalPotencyMeasured)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measured magical potency.';
                }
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
