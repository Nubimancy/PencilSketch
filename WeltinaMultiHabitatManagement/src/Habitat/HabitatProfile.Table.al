namespace Nubimancy.MultiHabitat.Habitat;

table 58000 "Habitat Profile"
{
    Caption = 'Habitat Profile';
    DataClassification = CustomerContent;
    DrillDownPageId = "Habitat List";
    LookupPageId = "Habitat List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for this habitat profile.';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the name of the habitat.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the habitat.';
        }
        field(10; "Habitat Type"; Enum "Habitat Type")
        {
            Caption = 'Habitat Type';
            ToolTip = 'Specifies the type of habitat environment.';
        }
        field(11; "Climate Zone"; Text[50])
        {
            Caption = 'Climate Zone';
            ToolTip = 'Specifies the climate zone classification for this habitat.';
        }
        field(20; "Min. Temperature (C)"; Decimal)
        {
            Caption = 'Min. Temperature (C)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the minimum required temperature in Celsius.';
        }
        field(21; "Max. Temperature (C)"; Decimal)
        {
            Caption = 'Max. Temperature (C)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the maximum required temperature in Celsius.';
        }
        field(22; "Min. Humidity (%)"; Decimal)
        {
            Caption = 'Min. Humidity (%)';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the minimum required humidity percentage.';
        }
        field(23; "Max. Humidity (%)"; Decimal)
        {
            Caption = 'Max. Humidity (%)';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the maximum required humidity percentage.';
        }
        field(30; "Lighting Type"; Text[50])
        {
            Caption = 'Lighting Type';
            ToolTip = 'Specifies the lighting requirements for this habitat.';
        }
        field(31; "Terrain Type"; Text[50])
        {
            Caption = 'Terrain Type';
            ToolTip = 'Specifies the terrain configuration for this habitat.';
        }
        field(40; "Total Capacity (Sq M)"; Decimal)
        {
            Caption = 'Total Capacity (Sq M)';
            DecimalPlaces = 0;
            MinValue = 0;
            ToolTip = 'Specifies the total capacity of the habitat in square meters.';
        }
        field(41; "Used Capacity (Sq M)"; Decimal)
        {
            Caption = 'Used Capacity (Sq M)';
            DecimalPlaces = 0;
            MinValue = 0;
            Editable = false;
            ToolTip = 'Specifies the currently used capacity in square meters.';
        }
        field(42; "Remaining Capacity (Sq M)"; Decimal)
        {
            Caption = 'Remaining Capacity (Sq M)';
            DecimalPlaces = 0;
            Editable = false;
            ToolTip = 'Specifies the remaining available capacity in square meters.';
            FieldClass = FlowField;
            // Calculated as Total - Used
        }
        field(50; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the BC Location associated with this habitat.';
        }
        field(60; "Seasonal Adjustment"; Boolean)
        {
            Caption = 'Seasonal Adjustment';
            ToolTip = 'Specifies whether this habitat requires seasonal environmental adjustments.';
        }
        field(61; "Summer Max. Temp. (C)"; Decimal)
        {
            Caption = 'Summer Max. Temp. (C)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the summer maximum temperature override in Celsius.';
        }
        field(62; "Winter Min. Temp. (C)"; Decimal)
        {
            Caption = 'Winter Min. Temp. (C)';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the winter minimum temperature override in Celsius.';
        }
        field(70; "Maintenance Interval (Days)"; Integer)
        {
            Caption = 'Maintenance Interval (Days)';
            MinValue = 0;
            ToolTip = 'Specifies the number of days between scheduled maintenance cycles.';
        }
        field(71; "Last Maintenance Date"; Date)
        {
            Caption = 'Last Maintenance Date';
            ToolTip = 'Specifies the date of the last completed maintenance.';
        }
        field(72; "Next Maintenance Date"; Date)
        {
            Caption = 'Next Maintenance Date';
            ToolTip = 'Specifies the next scheduled maintenance date.';
        }
        field(80; "No. of Creatures"; Integer)
        {
            Caption = 'No. of Creatures';
            Editable = false;
            ToolTip = 'Specifies the number of creatures currently assigned to this habitat.';
            FieldClass = FlowField;
            CalcFormula = count("Habitat Creature Assignment" where("Habitat Code" = field("Code"), Active = const(true)));
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(TypeKey; "Habitat Type")
        {
        }
        key(LocationKey; "Location Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name, "Habitat Type")
        {
        }
        fieldgroup(Brick; "Code", Name, "Habitat Type", "Total Capacity (Sq M)")
        {
        }
    }

    /// Calculates and updates the used capacity based on current creature assignments.
    procedure CalculateUsedCapacity()
    var
        HabitatCreatureAssignment: Record "Habitat Creature Assignment";
        TotalUsed: Decimal;
    begin
        HabitatCreatureAssignment.SetRange("Habitat Code", "Code");
        HabitatCreatureAssignment.SetRange(Active, true);
        HabitatCreatureAssignment.SetLoadFields("Space Required (Sq M)");
        if HabitatCreatureAssignment.FindSet() then
            repeat
                TotalUsed += HabitatCreatureAssignment."Space Required (Sq M)";
            until HabitatCreatureAssignment.Next() = 0;

        "Used Capacity (Sq M)" := TotalUsed;
        Modify();
    end;
}
