namespace Nubimancy.FighterProgression.Mentorship;

page 54005 "Mentorship Management"
{
    ApplicationArea = All;
    Caption = 'Mentorship Management';
    PageType = List;
    AboutTitle = 'Manage Fighter Mentorship Programs';
    AboutText = 'Track mentorship assignments, effectiveness scores, advancement rates, and cross-cultural pairing compatibility for fighter development programs.';
    SourceTable = "Mentorship Assignment";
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
                field("Mentor Resource No."; Rec."Mentor Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mentor resource number.';
                }
                field("Mentor Name"; Rec."Mentor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mentor name.';
                }
                field("Mentee Resource No."; Rec."Mentee Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mentee resource number.';
                }
                field("Mentee Name"; Rec."Mentee Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mentee name.';
                }
                field("Is Active"; Rec."Is Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the mentorship is active.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date.';
                }
                field("Matching Score %"; Rec."Matching Score %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the matching score.';
                }
                field("Combat Style Focus"; Rec."Combat Style Focus")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the combat style focus.';
                }
                field("Cross-Cultural"; Rec."Cross-Cultural")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is cross-cultural.';
                }
                field("Mentee Start Rank"; Rec."Mentee Start Rank")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mentee start rank.';
                }
                field("Mentee Current Rank"; Rec."Mentee Current Rank")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mentee current rank.';
                }
                field("Advancement Rate"; Rec."Advancement Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the advancement rate.';
                }
                field("Effectiveness Score %"; Rec."Effectiveness Score %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the effectiveness score.';
                    StyleExpr = EffectivenessStyle;
                }
                field("Milestones Completed"; Rec."Milestones Completed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies milestones completed.';
                }
                field("Milestones Total"; Rec."Milestones Total")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total milestones.';
                }
                field("Compensation Amount"; Rec."Compensation Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the compensation amount.';
                }
                field("Compensation Frequency"; Rec."Compensation Frequency")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the compensation frequency.';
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
            action(CalculateEffectiveness)
            {
                ApplicationArea = All;
                Caption = 'Calculate Effectiveness';
                Image = Calculate;
                ToolTip = 'Calculate mentorship effectiveness for the selected assignment.';

                trigger OnAction()
                var
                    MatchingAlgorithm: Codeunit "Mentorship Matching Algorithm";
                    RecCopy: Record "Mentorship Assignment";
                begin
                    RecCopy := Rec;
                    MatchingAlgorithm.CalculateEffectiveness(RecCopy);
                    RecCopy.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(CheckCulturalConflict)
            {
                ApplicationArea = All;
                Caption = 'Check Cultural Conflict';
                Image = Warning;
                ToolTip = 'Check for cultural fighting style conflicts between mentor and mentee.';

                trigger OnAction()
                var
                    MatchingAlgorithm: Codeunit "Mentorship Matching Algorithm";
                    ConflictMsg: Text[250];
                    NoConflictMsg: Label 'No cultural style conflict detected.';
                begin
                    ConflictMsg := MatchingAlgorithm.CheckCulturalStyleConflict(Rec."Mentor Resource No.", Rec."Mentee Resource No.");
                    if ConflictMsg <> '' then
                        Message(ConflictMsg)
                    else
                        Message(NoConflictMsg);
                end;
            }
        }
        area(Promoted)
        {
            actionref(CalculateEffectivenessRef; CalculateEffectiveness) { }
            actionref(CheckCulturalConflictRef; CheckCulturalConflict) { }
        }
    }

    var
        EffectivenessStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Rec."Effectiveness Score %" >= 200 then
            EffectivenessStyle := 'Favorable'
        else
            if Rec."Effectiveness Score %" >= 100 then
                EffectivenessStyle := 'Ambiguous'
            else
                EffectivenessStyle := 'Unfavorable';
    end;
}
