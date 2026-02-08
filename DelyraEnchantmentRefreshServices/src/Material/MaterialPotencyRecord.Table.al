namespace Nubimancy.EnchantRefresh.Material;

using Nubimancy.EnchantRefresh.CoreModel;

table 60030 MaterialPotencyRecord
{
    Caption = 'Material Potency Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this potency record.';
        }
        field(2; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the material item being tracked.';
        }
        field(3; ItemDescription; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field(ItemNo)));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the description of the material item.';
        }
        field(4; LotNo; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot number for this material batch.';
        }
        field(10; HarvestDate; Date)
        {
            Caption = 'Harvest Date';
            ToolTip = 'Specifies the date the material was harvested or created.';
        }
        field(11; PotencyDate; Date)
        {
            Caption = 'Potency Date';
            ToolTip = 'Specifies the date until which the material retains full potency.';
        }
        field(12; ExpiryDate; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies the date after which the material is considered expired and unusable.';
        }
        field(13; PotencyStatus; Enum PotencyStatus)
        {
            Caption = 'Potency Status';
            ToolTip = 'Specifies the current potency status of the material.';
        }
        field(20; CurrentPotencyPct; Decimal)
        {
            Caption = 'Current Potency %';
            DecimalPlaces = 2 : 2;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the current potency percentage of the material.';
        }
        field(21; DailyDecayRatePct; Decimal)
        {
            Caption = 'Daily Decay Rate %';
            DecimalPlaces = 2 : 5;
            ToolTip = 'Specifies the daily potency decay rate percentage.';
        }
        field(30; DimensionalStability; Option)
        {
            Caption = 'Dimensional Stability';
            OptionCaption = 'Stable,Sensitive,Volatile';
            OptionMembers = Stable,Sensitive,Volatile;
            ToolTip = 'Specifies the dimensional stability classification of this material.';
        }
        field(40; QuantityonHand; Decimal)
        {
            Caption = 'Quantity on Hand';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of this material currently available.';
        }
        field(41; QuantityReserved; Decimal)
        {
            Caption = 'Quantity Reserved';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity reserved for scheduled refresh commitments.';
        }
        field(42; UnitofMeasure; Code[10])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure".Code;
            ToolTip = 'Specifies the unit of measure for this material.';
        }
        field(50; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the storage location for this material.';
        }
        field(60; ProvenanceEntryNo; Integer)
        {
            Caption = 'Provenance Entry No.';
            TableRelation = MaterialProvenance.EntryNo;
            ToolTip = 'Specifies the linked provenance record for source tracking.';
        }
        field(70; SubstitutionItemNo; Code[20])
        {
            Caption = 'Substitution Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies an alternative material that can be substituted when this one is unavailable.';
        }
        field(71; SubstitutionQualityImpact; Text[100])
        {
            Caption = 'Substitution Quality Impact';
            ToolTip = 'Specifies the quality impact description when using the substitution material.';
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(ItemKey; ItemNo, LotNo)
        {
        }
        key(PotencyKey; PotencyStatus, ExpiryDate)
        {
        }
        key(ExpiryKey; ExpiryDate)
        {
        }
    }
}
