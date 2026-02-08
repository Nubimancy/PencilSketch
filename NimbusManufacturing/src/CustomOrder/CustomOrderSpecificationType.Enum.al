namespace Nubimancy.Manufacturing.CustomOrder;

enum 83041 CustomOrderSpecificationType
{
    Extensible = true;
    Caption = 'Custom Order Specification Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Material)
    {
        Caption = 'Material';
    }
    value(2; Dimension)
    {
        Caption = 'Dimension';
    }
    value(3; Finish)
    {
        Caption = 'Finish';
    }
    value(4; Enchantment)
    {
        Caption = 'Enchantment';
    }
    value(5; Other)
    {
        Caption = 'Other';
    }
}
