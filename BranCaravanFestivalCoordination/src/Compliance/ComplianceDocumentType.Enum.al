namespace Nubimancy.CaravanFestival.Compliance;

/// <summary>
/// Types of business documents that can be checked for cultural compliance.
/// Used to identify which document triggered a compliance check.
/// </summary>
enum 52007 "Compliance Document Type"
{
    Extensible = true;
    Caption = 'Compliance Document Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; "Sales Order")
    {
        Caption = 'Sales Order';
    }
    value(2; "Transfer Order")
    {
        Caption = 'Transfer Order';
    }
    value(3; "Purchase Order")
    {
        Caption = 'Purchase Order';
    }
}
