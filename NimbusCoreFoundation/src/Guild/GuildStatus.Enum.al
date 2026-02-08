namespace Nubimancy.CoreFoundation.Guild;

enum 80010 GuildStatus
{
    Extensible = true;
    Caption = 'Guild Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; Inactive)
    {
        Caption = 'Inactive';
    }
    value(3; Suspended)
    {
        Caption = 'Suspended';
    }
}
