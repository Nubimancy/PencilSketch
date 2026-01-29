namespace Nubimancy.MultiHabitat.Habitat;

page 58002 "Habitat List"
{
    ApplicationArea = All;
    Caption = 'Habitats';
    CardPageId = "Habitat Configuration Setup";
    Editable = false;
    PageType = List;
    SourceTable = "Habitat Profile";
    UsageCategory = Lists;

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
                    ToolTip = 'Specifies the name of the habitat.';
                }
                field("Habitat Type"; Rec."Habitat Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of habitat environment.';
                }
                field("Total Capacity (Sq M)"; Rec."Total Capacity (Sq M)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total capacity in square meters.';
                }
                field("Used Capacity (Sq M)"; Rec."Used Capacity (Sq M)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the used capacity in square meters.';
                }
                field("No. of Creatures"; Rec."No. of Creatures")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of creatures assigned.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the BC Location for this habitat.';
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
}
