namespace Nubimancy.Manufacturing.Setup;

table 83000 "Manufacturing Setup"
{
    Caption = 'Manufacturing Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the primary key for the manufacturing setup.';
        }
        field(10; "Production Order Nos."; Code[20])
        {
            Caption = 'Production Order Nos.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number series to use for production orders.';
            TableRelation = "No. Series";
        }
        field(11; "Custom Order Nos."; Code[20])
        {
            Caption = 'Custom Order Nos.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number series to use for custom orders.';
            TableRelation = "No. Series";
        }
        field(12; "Quality Test Nos."; Code[20])
        {
            Caption = 'Quality Test Nos.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the number series to use for quality tests.';
            TableRelation = "No. Series";
        }
        field(20; "Default Work Center"; Code[20])
        {
            Caption = 'Default Work Center';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the default work center for production operations.';
        }
        field(21; "Default Quality Profile"; Code[20])
        {
            Caption = 'Default Quality Profile';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the default quality control profile to apply to production.';
        }
        field(30; "Enable Retail Integration"; Boolean)
        {
            Caption = 'Enable Retail Integration';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether retail integration features are enabled.';
        }
        field(31; "Auto-Post Production Output"; Boolean)
        {
            Caption = 'Auto-Post Production Output';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether production output is automatically posted upon completion.';
        }
        field(32; "Require Quality Approval"; Boolean)
        {
            Caption = 'Require Quality Approval';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether quality approval is required before completing production orders.';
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
