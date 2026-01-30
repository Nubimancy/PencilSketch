namespace Nubimancy.FighterProgression.FighterProfile;

enum 54002 "Clearance Status"
{
    Extensible = true;
    Caption = 'Clearance Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Pending)
    {
        Caption = 'Pending';
    }
    value(2; Cleared)
    {
        Caption = 'Cleared';
    }
    value(3; Restricted)
    {
        Caption = 'Restricted';
    }
    value(4; Suspended)
    {
        Caption = 'Suspended';
    }
}
