namespace Nubimancy.MultiHabitat.Habitat;

page 58002 "Habitat List"
{
    ApplicationArea = All;
    Caption = 'Habitats';
    CardPageId = "Habitat Configuration Setup";
    Editable = false;
    PageType = List;
    AboutTitle = 'About Habitats';
    AboutText = 'View all habitat profiles with capacity metrics, creature assignments, and location information. Each habitat is configured for specific climate zones and habitat types to meet species requirements.';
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
                }
                field("Habitat Type"; Rec."Habitat Type")
                {
                    ApplicationArea = All;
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
