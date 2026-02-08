namespace Nubimancy.MultiHabitat.Habitat;

page 58000 "Habitat Management Dashboard"
{
    ApplicationArea = All;
    Caption = 'Habitat Management Dashboard';
    PageType = List;
    AboutTitle = 'About Habitat Management';
    AboutText = 'Centralized dashboard for managing habitats including capacity tracking, creature assignments, climate zones, and maintenance schedules. Monitor environmental conditions and optimize space utilization across all habitat facilities.';
    SourceTable = "Habitat Profile";
    UsageCategory = Lists;
    CardPageId = "Habitat Configuration Setup";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this habitat.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Habitat Type"; Rec."Habitat Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the habitat type.';
                }
                field("Climate Zone"; Rec."Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate zone.';
                }
                field("Total Capacity (Sq M)"; Rec."Total Capacity (Sq M)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total capacity in square meters.';
                }
                field("Used Capacity (Sq M)"; Rec."Used Capacity (Sq M)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies used capacity in square meters.';
                }
                field("No. of Creatures"; Rec."No. of Creatures")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of creatures currently assigned.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the BC Location.';
                }
                field("Seasonal Adjustment"; Rec."Seasonal Adjustment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether seasonal adjustments are enabled.';
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next maintenance date.';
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
            action(ConditionLog)
            {
                ApplicationArea = All;
                Caption = 'Condition Log';
                Image = Log;
                ToolTip = 'View the environmental condition log for this habitat.';
                RunObject = page "Habitat Condition Log";
                RunPageLink = "Habitat Code" = field("Code");
            }
            action(CreatureAssignments)
            {
                ApplicationArea = All;
                Caption = 'Creature Assignments';
                Image = Allocations;
                ToolTip = 'View creature assignments for this habitat.';
                RunObject = page "Habitat Creature Assignments";
                RunPageLink = "Habitat Code" = field("Code");
            }
        }
    }
}
