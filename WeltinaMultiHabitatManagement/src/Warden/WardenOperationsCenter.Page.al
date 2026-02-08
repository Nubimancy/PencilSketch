namespace Nubimancy.MultiHabitat.Warden;

page 58007 "Warden Operations Center"
{
    ApplicationArea = All;
    Caption = 'Warden Operations Center';
    PageType = List;
    AboutTitle = 'About Warden Operations';
    AboutText = 'Manage warden territories including geographic regions, required expertise, terrain types, climate zones, and operational risk levels. Coordinate active wardens and missions across territories with seasonal availability considerations.';
    SourceTable = "Warden Territory";
    UsageCategory = Lists;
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
                    ToolTip = 'Specifies the territory code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the territory name.';
                }
                field("Region Code"; Rec."Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the geographic region.';
                }
                field("Species Expertise Required"; Rec."Species Expertise Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the required species expertise.';
                }
                field("Terrain Type"; Rec."Terrain Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the terrain type.';
                }
                field("Climate Zone"; Rec."Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate zone.';
                }
                field("Active Wardens"; Rec."Active Wardens")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active Wardens.';
                }
                field("Active Missions"; Rec."Active Missions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of active missions.';
                }
                field("Risk Level"; Rec."Risk Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the operational risk level.';
                }
                field("Seasonal Availability"; Rec."Seasonal Availability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies seasonal availability patterns.';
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
            action(Missions)
            {
                ApplicationArea = All;
                Caption = 'Missions';
                Image = Task;
                ToolTip = 'View missions for this territory.';
                RunObject = page "Warden Mission Management";
                RunPageLink = "Territory Code" = field("Code");
            }
        }
    }
}
