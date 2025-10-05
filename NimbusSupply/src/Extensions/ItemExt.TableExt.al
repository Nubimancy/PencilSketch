namespace Nimbus.Supply.Extensions;

/// <summary>
/// Extends BC's Item table with Nimbus Supply fields
/// </summary>
tableextension 81000 ItemExt extends Item
{
    fields
    {
        field(81000; NIMRequiresSpecialHandling; Boolean)
        {
            Caption = 'Requires Special Handling';
            DataClassification = CustomerContent;
        }
        field(81001; NIMPreservationRequired; Boolean)
        {
            Caption = 'Preservation Required';
            DataClassification = CustomerContent;
        }
        field(81002; NIMMaxTransitDays; Integer)
        {
            Caption = 'Max Transit Days';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(81003; NIMHandlingCostPct; Decimal)
        {
            Caption = 'Handling Cost %';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 0 : 2;
        }
    }
}
