namespace Nubimancy.FighterProgression.CareerTransition;

page 54006 "Career Transition Planner"
{
    ApplicationArea = All;
    Caption = 'Career Transition Planner';
    PageType = List;
    AboutTitle = 'Plan Fighter Career Stage Transitions';
    AboutText = 'Evaluate readiness scores for career transitions using age, injury, performance, and skill factors. Generate recommendations for retirement, training, or guard placement roles.';
    SourceTable = "Career Transition Plan";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Fighter Resource No."; Rec."Fighter Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter resource number.';
                }
                field("Fighter Name"; Rec."Fighter Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter name.';
                }
                field("Current Career Stage"; Rec."Current Career Stage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current career stage.';
                }
                field("Recommended Career Stage"; Rec."Recommended Career Stage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recommended career stage.';
                }
                field("Evaluation Date"; Rec."Evaluation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the evaluation date.';
                }
                field("Readiness Score"; Rec."Readiness Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transition readiness score.';
                    StyleExpr = ReadinessStyle;
                }
                field("Age Factor"; Rec."Age Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the age factor.';
                }
                field("Injury Factor"; Rec."Injury Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the injury factor.';
                }
                field("Performance Factor"; Rec."Performance Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the performance factor.';
                }
                field("Skills Factor"; Rec."Skills Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the skills factor.';
                }
                field("Target Role"; Rec."Target Role")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target role.';
                }
                field("Transition Recommendation"; Rec."Transition Recommendation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the transition recommendation.';
                }
                field("Legacy Recognition"; Rec."Legacy Recognition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies legacy recognition notes.';
                }
                field("Post-Career Status"; Rec."Post-Career Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the post-career status.';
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
            action(EvaluateReadiness)
            {
                ApplicationArea = All;
                Caption = 'Evaluate Readiness';
                Image = Evaluate;
                ToolTip = 'Evaluate career transition readiness for the selected fighter.';

                trigger OnAction()
                var
                    Evaluator: Codeunit "Career Transition Evaluator";
                    TransitionPlan: Record "Career Transition Plan";
                begin
                    TransitionPlan.Init();
                    Evaluator.EvaluateReadiness(Rec."Fighter Resource No.", TransitionPlan);
                    TransitionPlan.Insert(true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action(PlacementBoard)
            {
                ApplicationArea = All;
                Caption = 'Guard Placement Board';
                Image = Allocations;
                RunObject = page "Guard Placement Board";
                ToolTip = 'View available guard and trainer placement opportunities.';
            }
        }
        area(Promoted)
        {
            actionref(EvaluateReadinessRef; EvaluateReadiness) { }
            actionref(PlacementBoardRef; PlacementBoard) { }
        }
    }

    var
        ReadinessStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Rec."Readiness Score" >= 75 then
            ReadinessStyle := 'Favorable'
        else
            if Rec."Readiness Score" >= 50 then
                ReadinessStyle := 'Ambiguous'
            else
                ReadinessStyle := 'Unfavorable';
    end;
}
