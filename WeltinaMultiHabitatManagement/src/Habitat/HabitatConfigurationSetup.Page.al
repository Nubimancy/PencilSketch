namespace Nubimancy.MultiHabitat.Habitat;

page 58001 "Habitat Configuration Setup"
{
    ApplicationArea = All;
    Caption = 'Habitat Configuration';
    PageType = Card;
    AboutTitle = 'About Habitat Configuration';
    AboutText = 'Configure detailed habitat settings including environmental requirements (temperature, humidity, lighting, terrain), capacity management, seasonal adjustments, and maintenance schedules to ensure optimal creature living conditions.';
    SourceTable = "Habitat Profile";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the habitat.';
                }
                field("Habitat Type"; Rec."Habitat Type")
                {
                    ApplicationArea = All;
                }
                field("Climate Zone"; Rec."Climate Zone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the climate zone for this habitat.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
            }
            group(EnvironmentalRequirements)
            {
                Caption = 'Environmental Requirements';
                field("Min. Temperature (C)"; Rec."Min. Temperature (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum required temperature in Celsius.';
                }
                field("Max. Temperature (C)"; Rec."Max. Temperature (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum required temperature in Celsius.';
                }
                field("Min. Humidity (%)"; Rec."Min. Humidity (%)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum required humidity percentage.';
                }
                field("Max. Humidity (%)"; Rec."Max. Humidity (%)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum required humidity percentage.';
                }
                field("Lighting Type"; Rec."Lighting Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lighting requirements.';
                }
                field("Terrain Type"; Rec."Terrain Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the terrain configuration.';
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';
                field("Total Capacity (Sq M)"; Rec."Total Capacity (Sq M)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total capacity in square meters.';
                }
                field("Used Capacity (Sq M)"; Rec."Used Capacity (Sq M)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the currently used capacity.';
                }
                field("No. of Creatures"; Rec."No. of Creatures")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of creatures assigned.';
                }
            }
            group(SeasonalAdjustments)
            {
                Caption = 'Seasonal Adjustments';
                field("Seasonal Adjustment"; Rec."Seasonal Adjustment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether seasonal adjustments are enabled.';
                }
                field("Summer Max. Temp. (C)"; Rec."Summer Max. Temp. (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the summer maximum temperature override.';
                }
                field("Winter Min. Temp. (C)"; Rec."Winter Min. Temp. (C)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the winter minimum temperature override.';
                }
            }
            group(Maintenance)
            {
                Caption = 'Maintenance';
                field("Maintenance Interval (Days)"; Rec."Maintenance Interval (Days)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the days between maintenance cycles.';
                }
                field("Last Maintenance Date"; Rec."Last Maintenance Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last maintenance date.';
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    ApplicationArea = All;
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
