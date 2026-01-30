namespace Nubimancy.AleQuality.BarrelTracking;

table 62011 "Barrel Enchantment Record"
{
    Caption = 'Barrel Enchantment Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this enchantment record.';
            AutoIncrement = true;
        }
        field(2; "Barrel No."; Code[20])
        {
            Caption = 'Barrel No.';
            DataClassification = CustomerContent;
            TableRelation = "Barrel Asset"."No.";
            ToolTip = 'Specifies the barrel this enchantment was applied to.';
        }
        field(10; "Enchantment Date"; Date)
        {
            Caption = 'Enchantment Date';
            ToolTip = 'Specifies the date the enchantment was applied.';
        }
        field(11; "Enchantment Type"; Text[50])
        {
            Caption = 'Enchantment Type';
            ToolTip = 'Specifies the type of preservation enchantment applied.';
        }
        field(12; "Performed By"; Text[100])
        {
            Caption = 'Performed By';
            ToolTip = 'Specifies who performed the enchantment (e.g., Delyra).';
        }
        field(20; "Expected Lifespan (Days)"; Integer)
        {
            Caption = 'Expected Lifespan (Days)';
            ToolTip = 'Specifies the expected enchantment lifespan in days at time of application.';
            MinValue = 0;
        }
        field(21; "Initial Effectiveness %"; Decimal)
        {
            Caption = 'Initial Effectiveness %';
            ToolTip = 'Specifies the measured effectiveness percentage immediately after enchantment.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(30; Cost; Decimal)
        {
            Caption = 'Cost';
            ToolTip = 'Specifies the cost of this enchantment or re-enchantment.';
            MinValue = 0;
            DecimalPlaces = 2;
        }
        field(31; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the vendor who provided the enchantment service.';
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this enchantment.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(BarrelKey; "Barrel No.", "Enchantment Date")
        {
        }
    }
}
