namespace Nubimancy.CaravanFestival.Compliance;

/// <summary>
/// Types of business documents that can be checked for cultural compliance.
/// Used to identify which document triggered a compliance check.
/// </summary>
enum 52007 ComplianceDocumentType
{
    Extensible = true;
    Caption = 'Compliance Document Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; SalesOrder)
    {
        Caption = 'Sales Order';
    }
    value(2; TransferOrder)
    {
        Caption = 'Transfer Order';
    }
    value(3; PurchaseOrder)
    {
        Caption = 'Purchase Order';
    }
}
