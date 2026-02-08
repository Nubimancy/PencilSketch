namespace Nubimancy.AleQuality.AleType;

table 62013 AleTypeProfile
{
    Caption = 'Ale Type Profile';
    DataClassification = CustomerContent;
    DrillDownPageId = "Ale Type Setup";
    LookupPageId = "Ale Type Setup";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for this ale type profile.';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the ale type.';
        }
        field(10; AleCategory; Enum "Ale Category")
        {
            Caption = 'Ale Category';
            ToolTip = 'Specifies the ale classification category.';
        }
        field(11; BrewingStyle; Text[50])
        {
            Caption = 'Brewing Style';
            ToolTip = 'Specifies the brewing style or method used (e.g., cold-fermented, volcanic heat).';
        }
        field(12; IngredientProfile; Text[250])
        {
            Caption = 'Ingredient Profile';
            ToolTip = 'Specifies the key ingredients and flavor characteristics of this ale type.';
        }
        field(20; OptimalServingTemp(C); Decimal)
        {
            Caption = 'Optimal Serving Temp (C)';
            ToolTip = 'Specifies the optimal serving temperature in Celsius.';
            DecimalPlaces = 1;
        }
        field(21; OptimalDeliveryWindow(Days); Integer)
        {
            Caption = 'Optimal Delivery Window (Days)';
            ToolTip = 'Specifies how many days after sealing the ale maintains peak quality.';
            MinValue = 0;
        }
        field(22; MaxShelfLife(Days); Integer)
        {
            Caption = 'Max Shelf Life (Days)';
            ToolTip = 'Specifies the maximum shelf life in days with preservation enchantment.';
            MinValue = 0;
        }
        field(30; RequiredEnchantmentType; Text[50])
        {
            Caption = 'Required Enchantment Type';
            ToolTip = 'Specifies the preservation enchantment type required for this ale (e.g., Lunar Stabilization).';
        }
        field(31; DegradationFactor; Decimal)
        {
            Caption = 'Degradation Factor';
            ToolTip = 'Specifies the degradation rate multiplier relative to standard (1.0). Higher = faster degradation.';
            DecimalPlaces = 2;
            MinValue = 0;
        }
        field(40; SeasonalAvailability; Boolean)
        {
            Caption = 'Seasonal Availability';
            ToolTip = 'Specifies whether this ale type is only available seasonally.';
        }
        field(41; SeasonStartMonth; Integer)
        {
            Caption = 'Season Start Month';
            ToolTip = 'Specifies the starting month for seasonal availability (1-12).';
            MinValue = 0;
            MaxValue = 12;
        }
        field(42; SeasonEndMonth; Integer)
        {
            Caption = 'Season End Month';
            ToolTip = 'Specifies the ending month for seasonal availability (1-12).';
            MinValue = 0;
            MaxValue = 12;
        }
        field(43; LimitedEdition; Boolean)
        {
            Caption = 'Limited Edition';
            ToolTip = 'Specifies whether this is a limited-edition ale with allocation rules.';
        }
        field(50; LunarCycleDependent; Boolean)
        {
            Caption = 'Lunar Cycle Dependent';
            ToolTip = 'Specifies whether this ale type quality depends on lunar cycle timing for brewing.';
        }
        field(51; OptimalMoonPhase; Text[30])
        {
            Caption = 'Optimal Moon Phase';
            ToolTip = 'Specifies the optimal moon phase for brewing this ale type (e.g., Silvara Full Moon).';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(CategoryKey; "Ale Category")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Description, "Ale Category")
        {
        }
        fieldgroup(Brick; "Code", Description, "Ale Category", "Optimal Delivery Window (Days)")
        {
        }
    }
}
