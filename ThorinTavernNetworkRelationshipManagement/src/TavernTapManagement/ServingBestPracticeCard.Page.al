namespace Nubimancy.TavernNetwork.TavernTapManagement;

page 63057 ServingBestPracticeCard
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Serving Best Practice';
    PageType = Card;
    SourceTable = ServingBestPractice;
    AboutTitle = 'About Serving Best Practice';
    AboutText = 'Define and maintain the standardised serving guidelines for a specific ale type. These guidelines help tavern staff deliver a consistent and high-quality experience to customers across the distribution network.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(AleTypeCode; Rec.AleTypeCode)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ale item these guidelines apply to.';
                }
            }
            group(ServingGuidelines)
            {
                Caption = 'Serving Guidelines';

                field(RecommendedServingTemp; Rec.RecommendedServingTemp)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ideal serving temperature in degrees Celsius.';
                }
                field(TempToleranceDegrees; Rec.TempToleranceDegrees)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the acceptable temperature variance in degrees Celsius.';
                }
                field(GlasswareType; Rec.GlasswareType)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the recommended glassware style.';
                }
                field(PourTechnique; Rec.PourTechnique)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies the recommended pouring technique.';
                }
            }
            group(Tasting)
            {
                Caption = 'Tasting & Pairing';

                field(TastingNotes; Rec.TastingNotes)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies the flavour profile and tasting notes for tavern staff education.';
                }
                field(FoodPairingNotes; Rec.FoodPairingNotes)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies recommended food pairings for this ale.';
                }
            }
            group(Storage)
            {
                Caption = 'Storage';

                field(StorageGuidelines; Rec.StorageGuidelines)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies storage conditions and shelf life guidance once tapped.';
                }
            }
            group(ReviewInfo)
            {
                Caption = 'Review';

                field(LastReviewedDate; Rec.LastReviewedDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies when these guidelines were last reviewed.';
                }
                field(ReviewedBy; Rec.ReviewedBy)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies who last reviewed these guidelines.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkReviewed)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Mark as Reviewed';
                Image = Approve;
                ToolTip = 'Set the Last Reviewed Date to today and record your user ID as the reviewer.';

                trigger OnAction()
                begin
                    Rec.LastReviewedDate := Today();
                    Rec.ReviewedBy := CopyStr(UserId(), 1, MaxStrLen(Rec.ReviewedBy));
                    Rec.Modify(true);
                end;
            }
        }
    }
}
