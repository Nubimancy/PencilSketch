namespace Nubimancy.CreatureCare.Species;

table 56000 "Species Profile"
{
    Caption = 'Species Profile';
    DataClassification = CustomerContent;
    LookupPageId = "Species List";
    DrillDownPageId = "Species List";

    fields
    {
        field(1; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the unique code identifying the species.';
            NotBlank = true;
        }
        field(2; "Species Name"; Text[100])
        {
            Caption = 'Species Name';
            ToolTip = 'Specifies the common name of the species.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the species.';
        }
        field(10; "Habitat Requirements"; Text[250])
        {
            Caption = 'Habitat Requirements';
            ToolTip = 'Specifies the habitat needs for this species.';
        }
        field(11; "Min. Temperature (C)"; Decimal)
        {
            Caption = 'Min. Temperature (C)';
            ToolTip = 'Specifies the minimum temperature requirement in Celsius.';
        }
        field(12; "Max. Temperature (C)"; Decimal)
        {
            Caption = 'Max. Temperature (C)';
            ToolTip = 'Specifies the maximum temperature requirement in Celsius.';
        }
        field(13; "Min. Humidity (%)"; Decimal)
        {
            Caption = 'Min. Humidity (%)';
            ToolTip = 'Specifies the minimum humidity percentage required.';
            MinValue = 0;
            MaxValue = 100;
        }
        field(14; "Max. Humidity (%)"; Decimal)
        {
            Caption = 'Max. Humidity (%)';
            ToolTip = 'Specifies the maximum humidity percentage tolerated.';
            MinValue = 0;
            MaxValue = 100;
        }
        field(15; "Light Requirements"; Text[100])
        {
            Caption = 'Light Requirements';
            ToolTip = 'Specifies the lighting needs for this species.';
        }
        field(16; "Terrain Type"; Text[100])
        {
            Caption = 'Terrain Type';
            ToolTip = 'Specifies the preferred terrain type for this species.';
        }
        field(20; "Diet Type"; Text[100])
        {
            Caption = 'Diet Type';
            ToolTip = 'Specifies the dietary classification for this species.';
        }
        field(21; "Social Behavior"; Text[250])
        {
            Caption = 'Social Behavior';
            ToolTip = 'Specifies the social behavioral traits of this species.';
        }
        field(22; "Known Health Risks"; Text[250])
        {
            Caption = 'Known Health Risks';
            ToolTip = 'Specifies known health risks associated with this species.';
        }
        field(30; "Conservation Priority"; Enum "Conservation Priority")
        {
            Caption = 'Conservation Priority';
            ToolTip = 'Specifies the conservation priority level aligned with IUCN Red List categories.';
        }
        field(31; "Endangered Status"; Boolean)
        {
            Caption = 'Endangered Status';
            ToolTip = 'Specifies whether the species is considered endangered.';
        }
        field(32; "Critical Population Threshold"; Integer)
        {
            Caption = 'Critical Population Threshold';
            ToolTip = 'Specifies the minimum population count before the species is flagged as critically low.';
        }
        field(40; "Avg. Lifespan (Years)"; Decimal)
        {
            Caption = 'Avg. Lifespan (Years)';
            ToolTip = 'Specifies the average lifespan in years for this species.';
        }
        field(41; "Gestation Period (Days)"; Integer)
        {
            Caption = 'Gestation Period (Days)';
            ToolTip = 'Specifies the average gestation period in days.';
        }
        field(42; "Breeding Min. Age (Years)"; Decimal)
        {
            Caption = 'Breeding Min. Age (Years)';
            ToolTip = 'Specifies the minimum age in years before breeding eligibility.';
        }
        field(43; "Genetic Diversity Threshold"; Decimal)
        {
            Caption = 'Genetic Diversity Threshold';
            ToolTip = 'Specifies the minimum genetic diversity score required for breeding (default 0.7).';
            InitValue = 0.7;
        }
        field(50; "Lunar Sensitivity"; Text[250])
        {
            Caption = 'Lunar Sensitivity';
            ToolTip = 'Specifies the lunar cycle sensitivity profile for this species.';
        }
        field(51; "Lunar Sensitive Moon"; Text[50])
        {
            Caption = 'Lunar Sensitive Moon';
            ToolTip = 'Specifies which moon phase most affects this species behavior.';
        }
        field(60; "Origin Region Code"; Code[20])
        {
            Caption = 'Origin Region Code';
            ToolTip = 'Specifies the region code where this species originates.';
        }
    }

    keys
    {
        key(PK; "Species Code")
        {
            Clustered = true;
        }
        key(ConservationIdx; "Conservation Priority")
        {
        }
    }
}
