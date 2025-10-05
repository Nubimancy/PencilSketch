namespace Nimbus.CoreFoundation.Guilds.Registry;

/// <summary>
/// Guild type classifications
/// </summary>
enum 80002 GuildType
{
    Extensible = true;

    value(0; General)
    {
        Caption = 'General';
    }
    value(1; Merchant)
    {
        Caption = 'Merchant';
    }
    value(2; Crafting)
    {
        Caption = 'Crafting';
    }
    value(3; Magical)
    {
        Caption = 'Magical';
    }
    value(4; Transportation)
    {
        Caption = 'Transportation';
    }
    value(5; Combat)
    {
        Caption = 'Combat';
    }
    value(6; Scholarly)
    {
        Caption = 'Scholarly';
    }
    value(7; Service)
    {
        Caption = 'Service';
    }
    value(8; Conservation)
    {
        Caption = 'Conservation';
    }
    value(9; Hospitality)
    {
        Caption = 'Hospitality';
    }
}
