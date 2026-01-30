namespace Nubimancy.Tournament.Structure;

page 53012 "Arena Rule Set Setup"
{
    Caption = 'Arena Rule Set Setup';
    PageType = List;
    SourceTable = "Arena Rule Set";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Arena Type"; Rec."Arena Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which arena type this rule applies to.';
                }
                field("Arena Profile Code"; Rec."Arena Profile Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the specific arena.';
                }
                field("Rule Code"; Rec."Rule Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rule code.';
                }
                field("Rule Description"; Rec."Rule Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rule description.';
                }
                field("Rule Category"; Rec."Rule Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the category of the rule.';
                }
                field("Modifier Value"; Rec."Modifier Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the modifier value.';
                }
                field("Restricted Technique"; Rec."Restricted Technique")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the restricted technique.';
                }
                field("Enforcement Level"; Rec."Enforcement Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enforcement level.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this rule is active.';
                }
            }
        }
    }
}
