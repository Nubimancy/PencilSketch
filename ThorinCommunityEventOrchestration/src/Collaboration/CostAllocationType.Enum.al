namespace Nubimancy.CommunityEvent.Collaboration;

enum 64011 "Cost Allocation Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Transport)
    {
        Caption = 'Transport';
    }
    value(2; Warehouse)
    {
        Caption = 'Warehouse';
    }
    value(3; Security)
    {
        Caption = 'Security';
    }
    value(4; Insurance)
    {
        Caption = 'Insurance';
    }
    value(5; Administrative)
    {
        Caption = 'Administrative';
    }
}
