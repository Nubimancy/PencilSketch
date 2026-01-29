namespace Nubimancy.Manufacturing.Production;

enum 83002 "Custom Order Status"
{
    Caption = 'Custom Order Status';
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Inquiry)
    {
        Caption = 'Inquiry';
    }
    value(2; Quoted)
    {
        Caption = 'Quoted';
    }
    value(3; Approved)
    {
        Caption = 'Approved';
    }
    value(4; InProduction)
    {
        Caption = 'In Production';
    }
    value(5; Completed)
    {
        Caption = 'Completed';
    }
    value(6; Delivered)
    {
        Caption = 'Delivered';
    }
}
