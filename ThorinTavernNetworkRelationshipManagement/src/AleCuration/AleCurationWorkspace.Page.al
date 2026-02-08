namespace Nubimancy.TavernNetwork.AleCuration;

page 63020 "Ale Curation Workspace"
{
    ApplicationArea = All;
    Caption = 'Ale Curation Workspace';
    PageType = List;
    AboutTitle = 'About Ale Curation';
    AboutText = 'Review and approve ale curation recommendations for taverns. Evaluate cultural alignment scores, projected sales velocity, confidence scores, and seasonal considerations for tavern network optimization.';
    SourceTable = "Ale Curation Recommendation";
    UsageCategory = Tasks;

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
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Recommendation Type"; Rec."Recommendation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of recommendation.';
                }
                field("Recommendation Date"; Rec."Recommendation Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this recommendation.';
                    StyleExpr = StatusStyle;
                }
                field("Cultural Alignment Score"; Rec."Cultural Alignment Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how well this ale aligns with the tavern.';
                }
                field("Projected Sales Velocity"; Rec."Projected Sales Velocity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the projected sales velocity.';
                }
                field("Confidence Score"; Rec."Confidence Score")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the engine confidence score.';
                }
                field(Rationale; Rec.Rationale)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the recommendation rationale.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the season, if applicable.';
                }
                field("Replace Item No."; Rec."Replace Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item to replace, if applicable.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                ToolTip = 'Approve this ale curation recommendation.';

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Approved);
                    Rec."Reviewed By" := CopyStr(UserId(), 1, 50);
                    Rec."Review Date" := Today();
                    Rec.Modify(true);
                end;
            }
            action(Reject)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Image = Reject;
                ToolTip = 'Reject this ale curation recommendation.';

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Rejected);
                    Rec."Reviewed By" := CopyStr(UserId(), 1, 50);
                    Rec."Review Date" := Today();
                    Rec.Modify(true);
                end;
            }
            action(GenerateRecommendations)
            {
                ApplicationArea = All;
                Caption = 'Generate Recommendations';
                Image = Suggest;
                ToolTip = 'Run the clientele analysis engine to generate new ale curation recommendations.';

                trigger OnAction()
                var
                    AnalysisEngine: Codeunit "Clientele Analysis Engine";
                begin
                    AnalysisEngine.AnalyzeAllTaverns();
                    Message(GenerationCompleteMsg);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    var
        StatusStyle: Text;
        GenerationCompleteMsg: Label 'Ale curation recommendations have been generated for all taverns.';

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            Rec.Status::Approved:
                StatusStyle := 'Favorable';
            Rec.Status::Rejected:
                StatusStyle := 'Unfavorable';
            Rec.Status::Pending:
                StatusStyle := 'Ambiguous';
            Rec.Status::Applied:
                StatusStyle := 'Strong';
            else
                StatusStyle := 'Standard';
        end;
    end;
}
