namespace Nimbus.Manufacturing.Enchantments;

table 83002 EnchantmentTemplate
{
    Caption = 'Enchantment Template';
    DataClassification = CustomerContent;
    LookupPageId = EnchantmentTemplateList;
    DrillDownPageId = EnchantmentTemplateList;

    fields
    {
        field(1; No; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(10; EnchantmentType; Text[50])
        {
            Caption = 'Enchantment Type';
            DataClassification = CustomerContent;
        }
        field(11; MagicalSchool; Text[50])
        {
            Caption = 'Magical School';
            DataClassification = CustomerContent;
        }
        field(12; DifficultyLevel; Integer)
        {
            Caption = 'Difficulty Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(20; TargetPotency; Integer)
        {
            Caption = 'Target Potency';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(21; MinimumCrafterSkillLevel; Integer)
        {
            Caption = 'Minimum Crafter Skill Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(30; EstimatedDurationHours; Decimal)
        {
            Caption = 'Estimated Duration (Hours)';
            DataClassification = CustomerContent;
        }
        field(31; MagicalEnergyRequired; Decimal)
        {
            Caption = 'Magical Energy Required';
            DataClassification = CustomerContent;
        }
        field(40; OptimalMoonPhase; Text[30])
        {
            Caption = 'Optimal Moon Phase';
            DataClassification = CustomerContent;
        }
        field(41; TimeOfDayRequirement; Text[50])
        {
            Caption = 'Time of Day Requirement';
            DataClassification = CustomerContent;
        }
        field(42; EnvironmentalConditions; Text[250])
        {
            Caption = 'Environmental Conditions';
            DataClassification = CustomerContent;
        }
        field(50; ProductionBOMNo; Code[20])
        {
            Caption = 'Production BOM No.';
            TableRelation = "Production BOM Header";
            DataClassification = CustomerContent;
        }
        field(51; RoutingNo; Code[20])
        {
            Caption = 'Routing No.';
            TableRelation = "Routing Header";
            DataClassification = CustomerContent;
        }
        field(60; SuccessRate; Decimal)
        {
            Caption = 'Success Rate %';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(61; RiskFactors; Text[250])
        {
            Caption = 'Risk Factors';
            DataClassification = CustomerContent;
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; No)
        {
            Clustered = true;
        }
        key(School; MagicalSchool)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime;
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime;
    end;
}
