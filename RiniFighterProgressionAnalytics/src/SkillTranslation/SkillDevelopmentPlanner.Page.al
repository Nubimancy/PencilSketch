namespace Nubimancy.FighterProgression.SkillTranslation;

page 54002 "Skill Development Planner"
{
    ApplicationArea = All;
    Caption = 'Skill Development Planner';
    PageType = List;
    AboutTitle = 'Assess and Develop Fighter Skills';
    AboutText = 'Analyze fighter skill portfolios, cultural style classifications, arena compatibility, technique effectiveness, and identify training gaps for skill translation across combat environments.';
    SourceTable = "Skill Assessment";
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
                field("Skill Code"; Rec."Skill Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the skill taxonomy code.';
                }
                field("Skill Name"; Rec."Skill Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the skill name.';
                }
                field("Skill Category"; Rec."Skill Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the skill category.';
                }
                field("Skill Level"; Rec."Skill Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current skill level.';
                }
                field("Matches Using Skill"; Rec."Matches Using Skill")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of matches using this skill.';
                }
                field("Cultural Tradition"; Rec."Cultural Tradition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural fighting tradition.';
                }
                field("Cultural Style Classification"; Rec."Cultural Style Classification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural style classification.';
                }
                field("Arena Strength"; Rec."Arena Strength")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is an arena strength.';
                }
                field("Arena Weakness"; Rec."Arena Weakness")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is an arena weakness.';
                }
                field("Training Recommendation"; Rec."Training Recommendation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies training recommendations.';
                }
                field("Gap Analysis Notes"; Rec."Gap Analysis Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies gap analysis notes.';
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
            action(AnalyzeGaps)
            {
                ApplicationArea = All;
                Caption = 'Analyze Skill Gaps';
                Image = Questionnaire;
                ToolTip = 'Run skill gap analysis for the selected fighter.';

                trigger OnAction()
                var
                    SkillEngine: Codeunit "Skill Translation Engine";
                    CompatibilityResult: Text[250];
                begin
                    CompatibilityResult := SkillEngine.AnalyzeArenaCompatibility(Rec."Fighter Resource No.", 'Volcanic');
                    Message(CompatibilityResult);
                end;
            }
        }
        area(Promoted)
        {
            actionref(AnalyzeGapsRef; AnalyzeGaps) { }
        }
    }
}
