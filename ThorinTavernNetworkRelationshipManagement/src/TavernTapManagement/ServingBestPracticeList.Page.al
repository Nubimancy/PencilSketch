namespace Nubimancy.TavernNetwork.TavernTapManagement;

page 63056 ServingBestPracticeList
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Serving Best Practices';
    PageType = List;
    SourceTable = ServingBestPractice;
    UsageCategory = Lists;
    CardPageId = ServingBestPracticeCard;
    AboutTitle = 'About Serving Best Practices';
    AboutText = 'Maintain standardised serving guidelines for each ale type — including recommended temperature, glassware, pour technique, and tasting notes. These guidelines are used to train tavern staff and ensure a consistent experience across the distribution network.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(AleTypeCode; Rec.AleTypeCode)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ale item these practices apply to.';
                }
                field(RecommendedServingTemp; Rec.RecommendedServingTemp)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ideal serving temperature in °C.';
                }
                field(GlasswareType; Rec.GlasswareType)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the recommended glassware style.';
                }
                field(LastReviewedDate; Rec.LastReviewedDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies when these guidelines were last reviewed.';
                }
                field(ReviewedBy; Rec.ReviewedBy)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies who last reviewed the guidelines.';
                }
            }
        }
    }
}
