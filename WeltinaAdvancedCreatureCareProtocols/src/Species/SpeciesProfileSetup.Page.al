namespace Nubimancy.CreatureCare.Species;

page 56000 "Species Profile Setup"
{
    ApplicationArea = All;
    Caption = 'Species Profile Setup';
    PageType = Card;
    AboutTitle = 'About Species Profiles';
    AboutText = 'Configure comprehensive species information including conservation status, environmental requirements, biological characteristics, breeding parameters, and lunar sensitivity. Essential foundation for proper creature care and habitat management.';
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
                }
                field("Species Name"; Rec."Species Name")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Conservation Priority"; Rec."Conservation Priority")
                {
                    ApplicationArea = All;
                }
                field("Endangered Status"; Rec."Endangered Status")
                {
                    ApplicationArea = All;
                }
                field("Critical Population Threshold"; Rec."Critical Population Threshold")
                {
                    ApplicationArea = All;
                }
                field("Origin Region Code"; Rec."Origin Region Code")
                {
                    ApplicationArea = All;
                }
            }
            group(Environment)
            {
                Caption = 'Environment';

                field("Habitat Requirements"; Rec."Habitat Requirements")
                {
                    ApplicationArea = All;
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
                }
                field("Terrain Type"; Rec."Terrain Type")
                {
                    ApplicationArea = All;
                }
            }
            group(Biology)
            {
                Caption = 'Biology';

                field("Diet Type"; Rec."Diet Type")
                {
                    ApplicationArea = All;
                }
                field("Social Behavior"; Rec."Social Behavior")
                {
                    ApplicationArea = All;
                }
                field("Known Health Risks"; Rec."Known Health Risks")
                {
                    ApplicationArea = All;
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
                }
                field("Lunar Sensitive Moon"; Rec."Lunar Sensitive Moon")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
