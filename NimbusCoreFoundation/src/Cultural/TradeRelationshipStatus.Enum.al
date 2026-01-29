namespace Nubimancy.CoreFoundation.Cultural;

enum 80004 "Trade Relationship Status"
{
    Extensible = true;
    Caption = 'Trade Relationship Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Active)
    {
        Caption = 'Active';
    }
    value(2; Suspended)
    {
        Caption = 'Suspended';
    }
    value(3; Restricted)
    {
        Caption = 'Restricted';
    }
}
