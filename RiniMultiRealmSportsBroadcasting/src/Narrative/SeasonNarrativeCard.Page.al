namespace Nubimancy.SportsBroadcasting.Narrative;

page 55032 "Season Narrative Card"
{
    Caption = 'Season Narrative';
    PageType = Card;
    AboutTitle = 'Define Season Storyline Details';
    AboutText = 'Create detailed narrative profiles with fighter participants, storyline tags, full story content, match statistics, fan engagement tracking, and promotional priority for broadcasting.';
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
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                }
                field("Tournament Code"; Rec."Tournament Code")
                {
                    ApplicationArea = All;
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
                }
                field("Win-Loss Record"; Rec."Win-Loss Record")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the win-loss record.';
                }
                field("Avg Score Differential"; Rec."Avg Score Differential")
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
                }
                field("Last Update Date"; Rec."Last Update Date")
                {
                    ApplicationArea = All;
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
