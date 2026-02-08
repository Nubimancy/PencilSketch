namespace Nubimancy.CreatureCare.Species;

page 56001 "Species List"
{
    ApplicationArea = All;
    Caption = 'Species List';
    PageType = List;
    AboutTitle = 'About Species';
    AboutText = 'Browse all species profiles with key information including conservation priority, endangered status, diet type, and average lifespan. Select a species to view detailed profile settings.';
    SourceTable = "Species Profile";
    UsageCategory = Lists;
    CardPageId = "Species Profile Setup";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                }
                field("Species Name"; Rec."Species Name")
                {
                    ApplicationArea = All;
                }
                field("Diet Type"; Rec."Diet Type")
                {
                    ApplicationArea = All;
                }
                field("Conservation Priority"; Rec."Conservation Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation priority level.';
                }
                field("Endangered Status"; Rec."Endangered Status")
                {
                    ApplicationArea = All;
                }
                field("Avg. Lifespan (Years)"; Rec."Avg. Lifespan (Years)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average lifespan in years.';
                }
                field("Origin Region Code"; Rec."Origin Region Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
