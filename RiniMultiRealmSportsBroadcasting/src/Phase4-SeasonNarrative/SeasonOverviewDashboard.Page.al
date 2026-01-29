namespace Nubimancy.SportsBroadcasting.Narrative;

using Nubimancy.SportsBroadcasting.Enums;

page 55203 "Season Overview Dashboard"
{
    Caption = 'Season Overview Dashboard';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Season Narrative";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Narratives)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number for this season narrative.';
                }
                field("Narrative Title"; Rec."Narrative Title")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the title of the storyline or narrative.';
                }
                field("Narrative Type"; Rec."Narrative Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of narrative.';
                }
                field("Fighter 1 Name"; Rec."Fighter 1 Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the primary fighter.';
                }
                field("Fighter 2 Name"; Rec."Fighter 2 Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the secondary fighter.';
                }
                field("Match Count"; Rec."Match Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total number of matches in this rivalry.';
                }
                field("Fighter 1 Wins"; Rec."Fighter 1 Wins")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the win count for fighter 1.';
                }
                field("Fighter 2 Wins"; Rec."Fighter 2 Wins")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the win count for fighter 2.';
                }
                field("Avg Score Differential"; Rec."Avg Score Differential")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average score difference.';
                }
                field("Fan Engagement Pct"; Rec."Fan Engagement Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fan engagement percentage relative to baseline.';
                }
                field("Storyline Tags"; Rec."Storyline Tags")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies tags for this narrative.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season this narrative belongs to.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this narrative is currently active.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(DetectRivalries)
            {
                Caption = 'Detect Rivalries';
                ToolTip = 'Scans match data to detect and update rivalries.';
                ApplicationArea = All;
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Tracker: Codeunit "Narrative Tracker";
                begin
                    Tracker.DetectRivalries();
                    CurrPage.Update(false);
                    Message('Rivalry detection complete.');
                end;
            }
            action(BroadcastNarrative)
            {
                Caption = 'Broadcast Narrative';
                ToolTip = 'Generates a broadcast message from the selected narrative.';
                ApplicationArea = All;
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Tracker: Codeunit "Narrative Tracker";
                    SourceCity: Code[20];
                begin
                    SourceCity := '';
                    Tracker.GenerateBroadcastFromNarrative(Rec, SourceCity);
                    Message('Broadcast generated from narrative: %1', Rec."Narrative Title");
                end;
            }
        }
        area(Navigation)
        {
            action(FanEngagement)
            {
                Caption = 'Fan Engagement Analytics';
                ToolTip = 'Opens the fan engagement analytics for this narrative.';
                ApplicationArea = All;
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Report;
                RunObject = page "Fan Engagement Analytics";
                RunPageLink = "Narrative Entry No." = field("Entry No.");
            }
            action(HallOfFame)
            {
                Caption = 'Hall of Fame';
                ToolTip = 'Opens the Hall of Fame.';
                ApplicationArea = All;
                Image = History;
                Promoted = true;
                PromotedCategory = Report;
                RunObject = page "Hall of Fame";
            }
        }
    }
}
