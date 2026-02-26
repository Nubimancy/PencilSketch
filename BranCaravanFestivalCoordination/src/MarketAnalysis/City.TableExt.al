namespace Nubimancy.CaravanFestival.MarketAnalysis;

using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Extends NimbusCoreFoundation's City table with festival and market analysis
/// fields for BranCaravanFestivalCoordination. Captures the current market activity
/// level (including festival peaks), and the seasonal peak window so that trade
/// opportunity detection and route profitability calculations can factor in city-level
/// demand cycles.
/// </summary>
tableextension 52043 BranFestivalCity extends City
{
    fields
    {
        field(52043; MarketActivityLevel; Option)
        {
            Caption = 'Market Activity Level';
            OptionMembers = Low,Normal,High,Festival;
            OptionCaption = 'Low,Normal,High,Festival';
            DataClassification = CustomerContent;
        }
        field(52044; PeakSeasonStart; Date)
        {
            Caption = 'Peak Season Start';
            DataClassification = CustomerContent;
        }
        field(52045; PeakSeasonEnd; Date)
        {
            Caption = 'Peak Season End';
            DataClassification = CustomerContent;
        }
    }
}
