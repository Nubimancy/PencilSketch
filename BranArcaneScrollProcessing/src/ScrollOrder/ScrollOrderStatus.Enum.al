namespace Nubimancy.ArcaneScroll.ScrollOrder;

enum 51006 "Scroll Order Status"
{
    Extensible = true;
    Caption = 'Scroll Order Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Received")
    {
        Caption = 'Received';
    }
    value(2; "Authenticated")
    {
        Caption = 'Authenticated';
    }
    value(3; "Pending Manual Review")
    {
        Caption = 'Pending Manual Review';
    }
    value(4; "Processing")
    {
        Caption = 'Processing';
    }
    value(5; "Completed")
    {
        Caption = 'Completed';
    }
    value(6; "Rejected")
    {
        Caption = 'Rejected';
    }
    value(7; "Backorder")
    {
        Caption = 'Backorder';
    }
}
