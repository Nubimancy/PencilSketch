namespace Nubimancy.EnchantRefresh.CoreModel;

table 60001 "Degradation Measurement"
{
    Caption = 'Degradation Measurement';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this degradation measurement.';
        }
        field(2; "Enchantment Type Code"; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = "Enchantment Type".Code;
            ToolTip = 'Specifies the enchantment type being measured.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the item whose enchantment is being measured.';
        }
        field(4; "Service Item No."; Code[20])
        {
            Caption = 'Service Item No.';
            TableRelation = "Service Item"."No.";
            ToolTip = 'Specifies the service item linked to this measurement.';
        }
        field(10; "Measurement Date"; Date)
        {
            Caption = 'Measurement Date';
            ToolTip = 'Specifies the date this degradation measurement was taken.';
        }
        field(11; "Effectiveness Pct"; Decimal)
        {
            Caption = 'Effectiveness %';
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the measured effectiveness percentage of the enchantment.';
        }
        field(12; "Degradation Level"; Enum "Degradation Level")
        {
            Caption = 'Degradation Level';
            ToolTip = 'Specifies the degradation level based on the effectiveness measurement.';
        }
        field(20; "Days Since Enchantment"; Integer)
        {
            Caption = 'Days Since Enchantment';
            ToolTip = 'Specifies the number of days since the enchantment was applied or last refreshed.';
        }
        field(21; "Predicted Days Remaining"; Integer)
        {
            Caption = 'Predicted Days Remaining';
            ToolTip = 'Specifies the predicted number of days before the enchantment reaches critical level.';
        }
        field(30; "Recommended Method"; Enum "Refresh Method")
        {
            Caption = 'Recommended Method';
            ToolTip = 'Specifies the recommended refresh method based on this measurement.';
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this measurement.';
        }
        field(50; "Measured By"; Code[50])
        {
            Caption = 'Measured By';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the user who took this measurement.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ItemKey; "Item No.", "Measurement Date")
        {
        }
        key(EnchantTypeKey; "Enchantment Type Code", "Measurement Date")
        {
        }
        key(ServiceItemKey; "Service Item No.", "Measurement Date")
        {
        }
    }
}
