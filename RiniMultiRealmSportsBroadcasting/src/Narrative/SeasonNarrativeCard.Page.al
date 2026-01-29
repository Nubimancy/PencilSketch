namespace Nubimancy.SportsBroadcasting.Narrative;

page 55032 "Season Narrative Card"
{
    Caption = 'Season Narrative';
    PageType = Card;
    SourceTable = "Season Narrative";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Narrative Code"; Rec."Narrative Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this season narrative.';
                }
                field("Narrative Type"; Rec."Narrative Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of narrative.';
                }
                field(Title; Rec.Title)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the title of this narrative.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this narrative.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of this narrative.';
                }
            }
            group(Participants)
            {
                Caption = 'Participants';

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
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season this narrative belongs to.';
                }
                field("Tournament Code"; Rec."Tournament Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tournament related to this narrative.';
                }
            }
            group(StoryDetails)
            {
                Caption = 'Story Details';

                field("Storyline Tags"; Rec."Storyline Tags")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies tags for categorizing this narrative.';
                }
                field(FullStoryField; FullStoryText)
                {
                    ApplicationArea = All;
                    Caption = 'Full Story';
                    ToolTip = 'Specifies the full storyline content.';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        Rec.SetFullStory(FullStoryText);
                    end;
                }
            }
            group(Statistics)
            {
                Caption = 'Statistics';

                field("Match Count"; Rec."Match Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of matches in this narrative.';
                }
                field("Win-Loss Record"; Rec."Win-Loss Record")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the win-loss record.';
                }
                field("Avg Score Differential"; Rec."Avg Score Differential")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average score differential in matches.';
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
                field("Promotional Priority"; Rec."Promotional Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the priority for promotional use.';
                }
            }
            group(Timeline)
            {
                Caption = 'Timeline';

                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this narrative began.';
                }
                field("Last Update Date"; Rec."Last Update Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this narrative was last updated.';
                }
            }
        }
    }

    var
        FullStoryText: Text;

    trigger OnAfterGetRecord()
    begin
        FullStoryText := Rec.GetFullStory();
    end;
}
