namespace Nubimancy.Tournament.Match;

using Nubimancy.Tournament.Arena;

page 53020 "Match Execution Console"
{
    Caption = 'Match Execution Console';
    PageType = Document;
    AboutTitle = 'Record Match Results and Environmental Conditions';
    AboutText = 'Use this console to document match outcomes, fighter performance, environmental severity levels, and arena-specific conditions for tournament brackets.';
    SourceTable = "Match Record";
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event.';
                }
                field("Round No."; Rec."Round No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the round.';
                }
                field("Match No."; Rec."Match No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the match number.';
                }
                field("Match Date"; Rec."Match Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the match date.';
                }
                field("Match Time"; Rec."Match Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the match start time.';
                }
            }
            group("Fighter A")
            {
                Caption = 'Fighter A';

                field("Fighter A Contact No."; Rec."Fighter A Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Fighter A contact.';
                }
                field("Fighter A Name"; Rec."Fighter A Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Fighter A name.';
                }
                field("Result for Fighter A"; Rec."Result for Fighter A")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the result for Fighter A.';
                }
                field("Rounds Won A"; Rec."Rounds Won A")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies rounds won by Fighter A.';
                }
                field("Judge Score A"; Rec."Judge Score A")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the judge score for Fighter A.';
                }
                field("Techniques Used A"; Rec."Techniques Used A")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies techniques used by Fighter A.';
                }
                field("Points Awarded A"; Rec."Points Awarded A")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies points awarded to Fighter A.';
                }
            }
            group("Fighter B")
            {
                Caption = 'Fighter B';

                field("Fighter B Contact No."; Rec."Fighter B Contact No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Fighter B contact.';
                }
                field("Fighter B Name"; Rec."Fighter B Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Fighter B name.';
                }
                field("Result for Fighter B"; Rec."Result for Fighter B")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the result for Fighter B.';
                }
                field("Rounds Won B"; Rec."Rounds Won B")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies rounds won by Fighter B.';
                }
                field("Judge Score B"; Rec."Judge Score B")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the judge score for Fighter B.';
                }
                field("Techniques Used B"; Rec."Techniques Used B")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies techniques used by Fighter B.';
                }
                field("Points Awarded B"; Rec."Points Awarded B")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies points awarded to Fighter B.';
                }
            }
            group("Environmental Conditions")
            {
                Caption = 'Environmental Conditions';

                field("Arena Type"; Rec."Arena Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena type.';
                }
                field("Arena Profile Code"; Rec."Arena Profile Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena.';
                }
                field("Environmental Severity"; Rec."Environmental Severity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the environmental severity.';
                    StyleExpr = GetSeverityStyle();
                }
                field("Environmental Risk %"; Rec."Environmental Risk %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the environmental risk percentage.';
                }
            }
            group("Cultural Review")
            {
                Caption = 'Cultural Review';

                field("Cultural Review Required"; Rec."Cultural Review Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether cultural review is required.';
                }
                field("Cultural Review Notes"; Rec."Cultural Review Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies cultural review notes.';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RecordResult)
            {
                Caption = 'Record Result';
                ToolTip = 'Records the match result and updates bracket advancement.';
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    MatchResultProcessor: Codeunit "Match Result Processor";
                begin
                    MatchResultProcessor.RecordMatchResult(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CheckEnvironment)
            {
                Caption = 'Check Environmental Safety';
                ToolTip = 'Validates current environmental conditions against safety thresholds.';
                ApplicationArea = All;
                Image = Warning;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SafetyValidator: Codeunit "Environmental Safety Validator";
                    ConditionsSafeMsg: Label 'Environmental conditions are within safe limits.';
                begin
                    SafetyValidator.ValidateConditionsForMatch(Rec."Arena Profile Code", Rec."Event No.");
                    Message(ConditionsSafeMsg);
                end;
            }
        }
    }

    local procedure GetSeverityStyle(): Text
    begin
        case Rec."Environmental Severity" of
            "Environmental Severity"::Normal:
                exit('Favorable');
            "Environmental Severity"::Elevated:
                exit('Ambiguous');
            "Environmental Severity"::Hazardous:
                exit('Attention');
            "Environmental Severity"::Dangerous:
                exit('Unfavorable');
            "Environmental Severity"::Extreme:
                exit('Unfavorable');
            else
                exit('Standard');
        end;
    end;
}
