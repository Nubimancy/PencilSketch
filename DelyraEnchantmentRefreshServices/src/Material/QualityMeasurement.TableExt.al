namespace Nubimancy.EnchantRefresh.Material;

using Nubimancy.Manufacturing.Quality;

/// <summary>
/// Extends QualityMeasurement with enchantment potency, material decay, and
/// hazard classification fields for enchantment refresh quality control.
/// </summary>
tableextension 60040 DelyraQualityMeasurement extends QualityMeasurement
{
    fields
    {
        field(60040; EnchantmentPotencyLevel; Decimal)
        {
            Caption = 'Enchantment Potency Level';
            ToolTip = 'Specifies the measured potency level of the enchantment at the time of this quality measurement.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
        field(60041; MaterialDecayRate; Decimal)
        {
            Caption = 'Material Decay Rate';
            ToolTip = 'Specifies the observed material decay rate recorded during this quality measurement.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(60042; HazardClassification; Code[10])
        {
            Caption = 'Hazard Classification';
            ToolTip = 'Specifies the hazard classification assigned to the material based on this quality measurement.';
            DataClassification = CustomerContent;
        }
    }
}
