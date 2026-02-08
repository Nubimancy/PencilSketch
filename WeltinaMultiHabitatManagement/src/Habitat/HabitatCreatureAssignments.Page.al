namespace Nubimancy.MultiHabitat.Habitat;

page 58004 "Habitat Creature Assignments"
{
    ApplicationArea = All;
    Caption = 'Habitat Creature Assignments';
    PageType = List;
    AboutTitle = 'About Creature Assignments';
    AboutText = 'Track which creatures are assigned to which habitats, including assignment dates, space requirements, and compatibility validations. Ensures appropriate habitat matching based on species needs and multi-species compatibility.';
    SourceTable = "Habitat Creature Assignment";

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
                field("Habitat Code"; Rec."Habitat Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the habitat.';
                }
                field("Creature No."; Rec."Creature No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the creature.';
                }
                field("Creature Name"; Rec."Creature Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the creature name.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species code.';
                }
                field("Species Name"; Rec."Species Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species name.';
                }
                field("Assignment Date"; Rec."Assignment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assignment date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this assignment is active.';
                }
                field("Space Required (Sq M)"; Rec."Space Required (Sq M)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the space required.';
                }
                field("Compatibility Validated"; Rec."Compatibility Validated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether compatibility was validated.';
                }
            }
        }
    }
}
