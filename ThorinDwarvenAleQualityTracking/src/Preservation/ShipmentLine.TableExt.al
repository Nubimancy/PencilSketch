namespace Nubimancy.AleQuality.Preservation;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Extends NimbusSupply's ShipmentLine with ale preservation tracking fields.
/// AleGrade identifies the quality grade of ale on this line; PreservationExpiryDate
/// and OptimalDeliveryWindowEnd are used by AlePreservationHandler to warn when
/// the enchantment may expire before the optimal delivery window closes.
/// </summary>
tableextension 62040 ThorinAleShipmentLine extends ShipmentLine
{
    fields
    {
        field(62040; AleGrade; Code[10])
        {
            Caption = 'Ale Grade';
            DataClassification = CustomerContent;
        }
        field(62041; PreservationExpiryDate; Date)
        {
            Caption = 'Preservation Expiry Date';
            DataClassification = CustomerContent;
        }
        field(62042; OptimalDeliveryWindowEnd; Date)
        {
            Caption = 'Optimal Delivery Window End';
            DataClassification = CustomerContent;
        }
    }
}
