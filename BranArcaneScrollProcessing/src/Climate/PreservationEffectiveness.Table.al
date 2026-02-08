namespace Nubimancy.ArcaneScroll.Climate;

table 51002 PreservationEffectiveness
{
    Caption = 'Preservation Effectiveness';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number for this preservation effectiveness record.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item being tracked for preservation effectiveness.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(3; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location where the item is stored.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(4; PreservationType; Enum "Preservation Type")
        {
            Caption = 'Preservation Type';
            ToolTip = 'Specifies the type of preservation spell applied.';
            DataClassification = CustomerContent;
        }
        field(5; SpellAppliedDate; Date)
        {
            Caption = 'Spell Applied Date';
            ToolTip = 'Specifies the date the preservation spell was applied.';
            DataClassification = CustomerContent;
        }
        field(6; InitialEffectivenessPct; Decimal)
        {
            Caption = 'Initial Effectiveness %';
            ToolTip = 'Specifies the initial effectiveness percentage when the preservation spell was applied.';
            DataClassification = CustomerContent;
            InitValue = 100;
            MinValue = 0;
            MaxValue = 100;
        }
        field(7; CurrentEffectivenessPct; Decimal)
        {
            Caption = 'Current Effectiveness %';
            ToolTip = 'Specifies the current calculated effectiveness percentage of the preservation spell.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(8; PreservationStatus; Enum "Preservation Status")
        {
            Caption = 'Preservation Status';
            ToolTip = 'Specifies the current preservation status based on effectiveness.';
            DataClassification = CustomerContent;
        }
        field(9; LastCalculatedDate; Date)
        {
            Caption = 'Last Calculated Date';
            ToolTip = 'Specifies the date when effectiveness was last calculated.';
            DataClassification = CustomerContent;
        }
        field(10; ClimateZoneCode; Code[20])
        {
            Caption = 'Climate Zone Code';
            ToolTip = 'Specifies the climate zone of the storage location.';
            DataClassification = CustomerContent;
            TableRelation = "Climate Zone".Code;
        }
        field(11; IsClimateCompatible; Boolean)
        {
            Caption = 'Is Climate Compatible';
            ToolTip = 'Specifies whether the preservation type is compatible with the storage climate.';
            DataClassification = CustomerContent;
        }
        field(12; DegradationRateApplied; Decimal)
        {
            Caption = 'Degradation Rate Applied';
            ToolTip = 'Specifies the actual degradation rate being applied per month.';
            DataClassification = CustomerContent;
        }
        field(13; NextRenewalDate; Date)
        {
            Caption = 'Next Renewal Date';
            ToolTip = 'Specifies the estimated date when preservation renewal will be needed.';
            DataClassification = CustomerContent;
        }
        field(14; TotalMaterialCost; Decimal)
        {
            Caption = 'Total Material Cost';
            ToolTip = 'Specifies the total preservation material cost accumulated.';
            DataClassification = CustomerContent;
        }
        field(15; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity of items under this preservation spell.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(ItemLocation; "Item No.", "Location Code") { }
        key(Status; "Preservation Status") { }
    }
}
