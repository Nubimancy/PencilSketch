namespace Nubimancy.TavernNetwork.TavernProfile;

using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Extends NimbusCoreFoundation's City table with tavern market intelligence fields.
/// TavernDensity records the number of taverns in the city for distribution planning;
/// AleMarketTier classifies the city's ale market to guide premium allocation decisions.
/// </summary>
tableextension 63043 ThorinTavernCity extends City
{
    fields
    {
        field(63043; TavernDensity; Integer)
        {
            Caption = 'Tavern Density';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(63044; AleMarketTier; Option)
        {
            Caption = 'Ale Market Tier';
            OptionMembers = Standard,Premium,Luxury;
            OptionCaption = 'Standard,Premium,Luxury';
            DataClassification = CustomerContent;
        }
    }
}
