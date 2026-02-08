namespace Nubimancy.Manufacturing.Setup;

using Nubimancy.Manufacturing;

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
            ToolTip = 'Specifies the primary key for the manufacturing setup.';
        }
        field(10; ProductionOrderNos.; Code[20])
        {
            Caption = 'Production Order Nos.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number series to use for production orders.';
            TableRelation = "No. Series";

            trigger OnValidate()
            var
                IntEvents: Codeunit IntegrationEvents;
                IsHandled: Boolean;
            begin
                IntEvents.OnBeforeValidateProductionOrderNos(Rec, IsHandled);
                if IsHandled then
                    exit;

                IntEvents.OnAfterValidateProductionOrderNos(Rec);
            end;
        }
        field(11; CustomOrderNos.; Code[20])
        {
            Caption = 'Custom Order Nos.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number series to use for custom orders.';
            TableRelation = "No. Series";
        }
        field(12; QualityTestNos.; Code[20])
        {
            Caption = 'Quality Test Nos.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number series to use for quality tests.';
            TableRelation = "No. Series";
        }
        field(20; DefaultWorkCenter; Code[20])
        {
            Caption = 'Default Work Center';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the default work center for production operations.';
            TableRelation = "Work Center";
        }
        field(21; DefaultQualityProfile; Code[20])
        {
            Caption = 'Default Quality Profile';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the default quality control profile to apply to production.';
            TableRelation = "Quality Checkpoint";
        }
        field(30; EnableRetailIntegration; Boolean)
        {
            Caption = 'Enable Retail Integration';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether retail integration features are enabled.';

            trigger OnValidate()
            var
                IntEvents: Codeunit IntegrationEvents;
                IsHandled: Boolean;
            begin
                IntEvents.OnBeforeValidateEnableRetailIntegration(Rec, IsHandled);
                if IsHandled then
                    exit;

                IntEvents.OnAfterValidateEnableRetailIntegration(Rec);
            end;
        }
        field(31; Auto-PostProductionOutput; Boolean)
        {
            Caption = 'Auto-Post Production Output';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether production output is automatically posted upon completion.';
        }
        field(32; RequireQualityApproval; Boolean)
        {
            Caption = 'Require Quality Approval';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether quality approval is required before completing production orders.';
        }
        field(40; DefaultDepositPercentage; Decimal)
        {
            Caption = 'Default Deposit Percentage';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the default deposit percentage required for custom orders.';
            InitValue = 0.30;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
            MaxValue = 1;
        }
        field(41; MinCustomOrderAmount; Decimal)
        {
            Caption = 'Min. Custom Order Amount';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the minimum amount required for custom orders.';
            InitValue = 1000;
            MinValue = 0;
        }
        field(50; MinPriorityRating; Integer)
        {
            Caption = 'Min. Priority Rating';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the minimum priority rating value for production orders.';
            InitValue = 1;
            MinValue = 1;
        }
        field(51; MaxPriorityRating; Integer)
        {
            Caption = 'Max. Priority Rating';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the maximum priority rating value for production orders.';
            InitValue = 5;
            MinValue = 1;
        }
        field(60; MinEnchantmentLevel; Integer)
        {
            Caption = 'Min. Enchantment Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the minimum enchantment level for production orders.';
            InitValue = 1;
            MinValue = 0;
        }
        field(61; MaxEnchantmentLevel; Integer)
        {
            Caption = 'Max. Enchantment Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the maximum enchantment level for production orders.';
            InitValue = 10;
            MinValue = 1;
        }
        field(70; QualityPassThresholdPct; Decimal)
        {
            Caption = 'Quality Pass Threshold %';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the quality pass threshold percentage.';
            InitValue = 85;
            MinValue = 0;
            MaxValue = 100;
        }
        field(71; CriticalDefectThreshold; Integer)
        {
            Caption = 'Critical Defect Threshold';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the threshold for critical defects in quality checks.';
            InitValue = 0;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
