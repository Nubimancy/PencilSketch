namespace Nubimancy.FighterProgression.PerformanceAnalytics;

page 54001 "Perf. Analytics Workspace"
{
    ApplicationArea = All;
    Caption = 'Performance Analytics Workspace';
    PageType = List;
    AboutTitle = 'Analyze Cross-Arena Fighter Performance';
    AboutText = 'View normalized performance scores adjusted for arena difficulty, opponent strength, technique effectiveness, and peer comparison analytics across multiple combat environments.';
    SourceTable = "Performance Metric";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique entry number.';
                }
                field("Fighter Resource No."; Rec."Fighter Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter resource number.';
                }
                field("Arena Code"; Rec."Arena Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena code.';
                }
                field("Arena Name"; Rec."Arena Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena name.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season code.';
                }
                field("Match Date"; Rec."Match Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the match date.';
                }
                field("Raw Score"; Rec."Raw Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the raw performance score.';
                }
                field("Arena Difficulty Factor"; Rec."Arena Difficulty Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena difficulty weighting factor.';
                }
                field("Opponent Strength Factor"; Rec."Opponent Strength Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opponent strength weighting factor.';
                }
                field("Normalized Score"; Rec."Normalized Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the normalized score.';
                    StyleExpr = NormalizedScoreStyle;
                }
                field(Win; Rec.Win)
                {
                    ApplicationArea = All;
                }
                field("Technique Used"; Rec."Technique Used")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary technique used.';
                }
                field("Technique Effectiveness %"; Rec."Technique Effectiveness %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies technique effectiveness percentage.';
                }
                field("Peer Rank Tier"; Rec."Peer Rank Tier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the peer rank tier.';
                }
                field("Peer Average Score"; Rec."Peer Average Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the peer average normalized score.';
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
            action(NormalizeScores)
            {
                ApplicationArea = All;
                Caption = 'Normalize Scores';
                Image = Calculate;
                ToolTip = 'Recalculate normalized scores for the selected fighter.';

                trigger OnAction()
                var
                    PerfEngine: Codeunit "Perf. Normalization Engine";
                begin
                    PerfEngine.NormalizeFighterPerformance(Rec."Fighter Resource No.");
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(NormalizeScoresRef; NormalizeScores) { }
        }
    }

    var
        NormalizedScoreStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Rec."Normalized Score" >= 130 then
            NormalizedScoreStyle := 'Favorable'
        else
            if Rec."Normalized Score" >= 100 then
                NormalizedScoreStyle := 'Ambiguous'
            else
                NormalizedScoreStyle := 'Unfavorable';
    end;
}
