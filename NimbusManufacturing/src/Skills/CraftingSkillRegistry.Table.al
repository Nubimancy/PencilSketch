namespace Nimbus.Manufacturing.Skills;

table 83020 CraftingSkillRegistry
{
    Caption = 'Crafting Skill Registry';
    DataClassification = CustomerContent;
    LookupPageId = CraftingSkillRegistryList;
    DrillDownPageId = CraftingSkillRegistryList;

    fields
    {
        field(1; ResourceNo; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource;
            DataClassification = CustomerContent;
        }
        field(2; MagicalSchool; Text[50])
        {
            Caption = 'Magical School';
            DataClassification = CustomerContent;
        }
        field(3; ResourceName; Text[100])
        {
            Caption = 'Resource Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name where("No." = field(ResourceNo)));
            Editable = false;
        }
        field(10; SkillLevel; Integer)
        {
            Caption = 'Skill Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(11; CertificationLevel; Text[50])
        {
            Caption = 'Certification Level';
            DataClassification = CustomerContent;
        }
        field(12; YearsOfExperience; Integer)
        {
            Caption = 'Years of Experience';
            DataClassification = CustomerContent;
        }
        field(20; SpecializationArea; Text[100])
        {
            Caption = 'Specialization Area';
            DataClassification = CustomerContent;
        }
        field(21; MaxComplexityLevel; Integer)
        {
            Caption = 'Max Complexity Level';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(30; MasterCrafterNo; Code[20])
        {
            Caption = 'Master Crafter No.';
            TableRelation = Resource;
            DataClassification = CustomerContent;
        }
        field(31; ApprenticeshipStartDate; Date)
        {
            Caption = 'Apprenticeship Start Date';
            DataClassification = CustomerContent;
        }
        field(32; ApprenticeshipEndDate; Date)
        {
            Caption = 'Apprenticeship End Date';
            DataClassification = CustomerContent;
        }
        field(40; SuccessfulEnchantments; Integer)
        {
            Caption = 'Successful Enchantments';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(41; FailedEnchantments; Integer)
        {
            Caption = 'Failed Enchantments';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(42; SuccessRate; Decimal)
        {
            Caption = 'Success Rate %';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50; LastTrainingDate; Date)
        {
            Caption = 'Last Training Date';
            DataClassification = CustomerContent;
        }
        field(51; NextCertificationDate; Date)
        {
            Caption = 'Next Certification Date';
            DataClassification = CustomerContent;
        }
        field(60; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }
        field(100; Active; Boolean)
        {
            Caption = 'Active';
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
        key(PK; ResourceNo, MagicalSchool)
        {
            Clustered = true;
        }
        key(SkillLevel; SkillLevel)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime;
        UpdateSuccessRate();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime;
        UpdateSuccessRate();
    end;

    local procedure UpdateSuccessRate()
    var
        TotalEnchantments: Integer;
    begin
        TotalEnchantments := SuccessfulEnchantments + FailedEnchantments;
        if TotalEnchantments > 0 then
            SuccessRate := (SuccessfulEnchantments / TotalEnchantments) * 100
        else
            SuccessRate := 0;
    end;
}
