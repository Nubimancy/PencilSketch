namespace Nubimancy.SportsBroadcasting.Promotion;

enum 55011 "Campaign Status"
{
    Extensible = true;
    Caption = 'Campaign Status';

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; "Pending Validation")
    {
        Caption = 'Pending Validation';
    }
    value(2; Approved)
    {
        Caption = 'Approved';
    }
    value(3; Active)
    {
        Caption = 'Active';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
