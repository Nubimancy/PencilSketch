namespace Nimbus.Manufacturing.Setup;

table 83000 ManufacturingSetup
{
    Caption = 'Manufacturing Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PrimaryKey; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = CustomerContent;
        }
        field(10; EnchantmentTemplateNos; Code[20])
        {
            Caption = 'Enchantment Template Nos.';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }
        field(11; QualityInspectionNos; Code[20])
        {
            Caption = 'Quality Inspection Nos.';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }
        field(20; DefaultMagicalPotencyThreshold; Integer)
        {
            Caption = 'Default Magical Potency Threshold';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(21; RequireQualityInspection; Boolean)
        {
            Caption = 'Require Quality Inspection';
            DataClassification = CustomerContent;
        }
        field(30; MoonPhaseTrackingEnabled; Boolean)
        {
            Caption = 'Moon Phase Tracking Enabled';
            DataClassification = CustomerContent;
        }
        field(31; OptimalCastingHourStart; Time)
        {
            Caption = 'Optimal Casting Hour Start';
            DataClassification = CustomerContent;
        }
        field(32; OptimalCastingHourEnd; Time)
        {
            Caption = 'Optimal Casting Hour End';
            DataClassification = CustomerContent;
        }
        field(100; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; PrimaryKey)
        {
            Clustered = true;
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
