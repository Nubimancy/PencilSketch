namespace Nubimancy.CoreFoundation.Hero;

/// <summary>
/// Classifies the level of diplomatic recognition a hero holds in a given kingdom.
/// Higher status levels unlock preferential customs treatment and contested route access.
/// </summary>
enum 80045 HeroDiplomaticStatusLevel
{
    Extensible = true;

    value(0; Unknown)
    {
        Caption = 'Unknown';
    }
    value(1; Unrecognised)
    {
        Caption = 'Unrecognised';
    }
    value(2; Tolerated)
    {
        Caption = 'Tolerated';
    }
    value(3; Recognised)
    {
        Caption = 'Recognised';
    }
    value(4; Neutral)
    {
        Caption = 'Neutral';
    }
    value(5; FriendlyAlly)
    {
        Caption = 'Friendly Ally';
    }
    value(6; FullAmbassador)
    {
        Caption = 'Full Ambassador';
    }
}
