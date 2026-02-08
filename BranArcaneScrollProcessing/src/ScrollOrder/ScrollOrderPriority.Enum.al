namespace Nubimancy.ArcaneScroll.ScrollOrder;

/// <summary>
/// Priority levels for scroll orders to indicate urgency of processing.
/// Higher priority orders should be processed first.
/// </summary>
enum 51008 "Scroll Order Priority"
{
    Extensible = true;
    Caption = 'Scroll Order Priority';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Low)
    {
        Caption = 'Low';
    }
    value(2; Normal)
    {
        Caption = 'Normal';
    }
    value(3; High)
    {
        Caption = 'High';
    }
    value(4; Urgent)
    {
        Caption = 'Urgent';
    }
}
