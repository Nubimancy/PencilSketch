namespace Nubimancy.FighterProgression.HealthInjury;

page 54003 "Injury Medical Management"
{
    ApplicationArea = All;
    Caption = 'Injury & Medical Management';
    PageType = List;
    AboutTitle = 'Monitor Fighter Injuries and Recovery';
    AboutText = 'Track injury records, severity levels, recovery timelines, pattern alerts, and healer treatment for fighter health management across tournament competitions.';
    SourceTable = "Injury Record";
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
                field("Injury Date"; Rec."Injury Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the injury date.';
                }
                field("Injury Type"; Rec."Injury Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the injury type.';
                }
                field("Body Region"; Rec."Body Region")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the body region affected.';
                }
                field(Severity; Rec.Severity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the severity.';
                }
                field("Is Active"; Rec."Is Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the injury is active.';
                }
                field("Recovery Weeks Estimate"; Rec."Recovery Weeks Estimate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies estimated recovery weeks.';
                }
                field("Expected Return Date"; Rec."Expected Return Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected return date.';
                }
                field("Actual Return Date"; Rec."Actual Return Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual return date.';
                }
                field("Arena Name"; Rec."Arena Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the arena where the injury occurred.';
                }
                field("Match Context"; Rec."Match Context")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the match context.';
                }
                field("Pattern Alert"; Rec."Pattern Alert")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a pattern alert was triggered.';
                    StyleExpr = PatternAlertStyle;
                }
                field("Pattern Alert Description"; Rec."Pattern Alert Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pattern alert description.';
                }
                field("Healer Name"; Rec."Healer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the treating healer.';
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
        area(Navigation)
        {
            action(MedicalClearances)
            {
                ApplicationArea = All;
                Caption = 'Medical Clearances';
                Image = Certificate;
                RunObject = page "Medical Clearance List";
                RunPageLink = "Fighter Resource No." = field("Fighter Resource No.");
                ToolTip = 'View medical clearances for this fighter.';
            }
        }
        area(Promoted)
        {
            actionref(MedicalClearancesRef; MedicalClearances) { }
        }
    }

    var
        PatternAlertStyle: Text;

    trigger OnAfterGetRecord()
    begin
        if Rec."Pattern Alert" then
            PatternAlertStyle := 'Unfavorable'
        else
            PatternAlertStyle := 'Standard';
    end;
}
