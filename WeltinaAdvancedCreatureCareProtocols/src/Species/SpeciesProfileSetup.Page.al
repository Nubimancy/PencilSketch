namespace Nubimancy.CreatureCare.Species;

page 56000 "Species Profile Setup"
{
    ApplicationArea = All;
    Caption = 'Species Profile Setup';
    PageType = Card;
    SourceTable = "Species Profile";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code identifying the species.';
                }
                field("Species Name"; Rec."Species Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the common name of the species.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the species.';
                }
                field("Conservation Priority"; Rec."Conservation Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation priority level aligned with IUCN Red List categories.';
                }
                field("Endangered Status"; Rec."Endangered Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the species is considered endangered.';
                }
                field("Critical Population Threshold"; Rec."Critical Population Threshold")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum population count before the species is flagged as critically low.';
                }
                field("Origin Region Code"; Rec."Origin Region Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the region code where this species originates.';
                }
            }
            group(Environment)
            {
                Caption = 'Environment';

                field("Habitat Requirements"; Rec."Habitat Requirements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the habitat needs for this species.';
                }
                field("Min. Temperature (C)"; Rec."Min. Temperature (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum temperature requirement in Celsius.';
                }
                field("Max. Temperature (C)"; Rec."Max. Temperature (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum temperature requirement in Celsius.';
                }
                field("Min. Humidity (%)"; Rec."Min. Humidity (%)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum humidity percentage required.';
                }
                field("Max. Humidity (%)"; Rec."Max. Humidity (%)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum humidity percentage tolerated.';
                }
                field("Light Requirements"; Rec."Light Requirements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lighting needs for this species.';
                }
                field("Terrain Type"; Rec."Terrain Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preferred terrain type for this species.';
                }
            }
            group(Biology)
            {
                Caption = 'Biology';

                field("Diet Type"; Rec."Diet Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the dietary classification for this species.';
                }
                field("Social Behavior"; Rec."Social Behavior")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the social behavioral traits of this species.';
                }
                field("Known Health Risks"; Rec."Known Health Risks")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies known health risks associated with this species.';
                }
                field("Avg. Lifespan (Years)"; Rec."Avg. Lifespan (Years)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average lifespan in years for this species.';
                }
            }
            group(Breeding)
            {
                Caption = 'Breeding';

                field("Gestation Period (Days)"; Rec."Gestation Period (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average gestation period in days.';
                }
                field("Breeding Min. Age (Years)"; Rec."Breeding Min. Age (Years)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum age in years before breeding eligibility.';
                }
                field("Genetic Diversity Threshold"; Rec."Genetic Diversity Threshold")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum genetic diversity score required for breeding.';
                }
            }
            group(LunarSensitivity)
            {
                Caption = 'Lunar Sensitivity';

                field("Lunar Sensitivity"; Rec."Lunar Sensitivity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lunar cycle sensitivity profile for this species.';
                }
                field("Lunar Sensitive Moon"; Rec."Lunar Sensitive Moon")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which moon phase most affects this species behavior.';
                }
            }
        }
    }
}
