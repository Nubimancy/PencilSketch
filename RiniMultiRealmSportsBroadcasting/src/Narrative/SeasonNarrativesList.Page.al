namespace Nubimancy.SportsBroadcasting.Narrative;

page 55031 "Season Narratives List"
{
    Caption = 'Season Narratives';
    PageType = List;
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
                    ToolTip = 'Specifies the unique identifier for this season narrative.';
                }
                field(Title; Rec.Title)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the title of this narrative.';
                }
                field("Narrative Type"; Rec."Narrative Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of narrative.';
                }
                field("Primary Fighter Code"; Rec."Primary Fighter Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary fighter in this narrative.';
                }
                field("Secondary Fighter Code"; Rec."Secondary Fighter Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the secondary fighter (for rivalries).';
                }
                field("Fan Engagement Score"; Rec."Fan Engagement Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fan engagement score for this narrative.';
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
                begin
                    Content := Tracker.GeneratePromotionalContent(Rec."Narrative Code");
                    Message('Generated Promotional Content:\%1', Content);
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
                begin
                    Tracker.UpdateFanEngagement(Rec."Narrative Code");
                    CurrPage.Update(false);
                    Message('Fan engagement updated.');
                end;
            }
        }
    }
}
