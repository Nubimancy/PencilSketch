namespace Nubimancy.EnchantRefresh.CoreModel;

table 60001 DegradationMeasurement
{
    Caption = 'Degradation Measurement';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this degradation measurement.';
        }
        field(2; EnchantmentTypeCode; Code[20])
        {
            Caption = 'Enchantment Type Code';
            TableRelation = EnchantmentType.Code;
            ToolTip = 'Specifies the enchantment type being measured.';
        }
        field(3; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the item whose enchantment is being measured.';
        }
        field(4; ServiceItemNo; Code[20])
        {
            Caption = 'Service Item No.';
            TableRelation = "Service Item"."No.";
            ToolTip = 'Specifies the service item linked to this measurement.';
        }
        field(10; MeasurementDate; Date)
        {
            Caption = 'Measurement Date';
            ToolTip = 'Specifies the date this degradation measurement was taken.';
        }
        field(11; EffectivenessPct; Decimal)
        {
            Caption = 'Effectiveness %';
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the measured effectiveness percentage of the enchantment.';
        }
        field(12; DegradationLevel; Enum DegradationLevel)
        {
            Caption = 'Degradation Level';
            ToolTip = 'Specifies the degradation level based on the effectiveness measurement.';
        }
        field(20; DaysSinceEnchantment; Integer)
        {
            Caption = 'Days Since Enchantment';
            ToolTip = 'Specifies the number of days since the enchantment was applied or last refreshed.';
        }
        field(21; PredictedDaysRemaining; Integer)
        {
            Caption = 'Predicted Days Remaining';
            ToolTip = 'Specifies the predicted number of days before the enchantment reaches critical level.';
        }
        field(30; RecommendedMethod; Enum RefreshMethod)
        {
            Caption = 'Recommended Method';
            ToolTip = 'Specifies the recommended refresh method based on this measurement.';
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this measurement.';
        }
        field(50; MeasuredBy; Code[50])
        {
            Caption = 'Measured By';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the user who took this measurement.';
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(ItemKey; ItemNo, MeasurementDate)
        {
        }
        key(EnchantTypeKey; EnchantmentTypeCode, MeasurementDate)
        {
        }
        key(ServiceItemKey; ServiceItemNo, MeasurementDate)
        {
        }
    }
}
