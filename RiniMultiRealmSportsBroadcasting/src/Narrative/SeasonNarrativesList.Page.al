namespace Nubimancy.SportsBroadcasting.Narrative;

page 55031 "Season Narratives List"
{
    Caption = 'Season Narratives';
    PageType = List;
    AboutTitle = 'Manage Season Storylines and Narratives';
    AboutText = 'Track fighter rivalries, tournament storylines, fan engagement scores, trending narratives, and promotional priority for broadcast content generation.';
    SourceTable = "Season Narrative";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Season Narrative Card";

    layout
    {
        area(Content)
        {
            repeater(NarrativesGroup)
            {
                field("Narrative Code"; Rec."Narrative Code")
                {
                    ApplicationArea = All;
                }
                field(Title; Rec.Title)
                {
                    ApplicationArea = All;
                }
                field("Narrative Type"; Rec."Narrative Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of narrative.';
                }
                field("Primary Fighter Code"; Rec."Primary Fighter Code")
                {
                    ApplicationArea = All;
                }
                field("Secondary Fighter Code"; Rec."Secondary Fighter Code")
                {
                    ApplicationArea = All;
                }
                field("Fan Engagement Score"; Rec."Fan Engagement Score")
                {
                    ApplicationArea = All;
                }
                field(Trending; Rec.Trending)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this narrative is currently trending.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of this narrative.';
                }
                field("Promotional Priority"; Rec."Promotional Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority for promotional use.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GeneratePromoContent)
            {
                ApplicationArea = All;
                Caption = 'Generate Promotional Content';
                ToolTip = 'Generate promotional content for this narrative.';
                Image = CreateDocument;

                trigger OnAction()
                var
                    Tracker: Codeunit "Narrative Tracker";
                    Content: Text;
                    PromoContentGeneratedMsg: Label 'Generated Promotional Content:\%1', Comment = '%1 = Content';
                begin
                    Content := Tracker.GeneratePromotionalContent(Rec."Narrative Code");
                    Message(PromoContentGeneratedMsg, Content);
                end;
            }
            action(UpdateEngagement)
            {
                ApplicationArea = All;
                Caption = 'Update Fan Engagement';
                ToolTip = 'Recalculate fan engagement metrics for this narrative.';
                Image = UpdateDescription;

                trigger OnAction()
                var
                    Tracker: Codeunit "Narrative Tracker";
                    EngagementUpdatedMsg: Label 'Fan engagement updated.';
                begin
                    Tracker.UpdateFanEngagement(Rec."Narrative Code");
                    CurrPage.Update(false);
                    Message(EngagementUpdatedMsg);
                end;
            }
        }
    }
}
