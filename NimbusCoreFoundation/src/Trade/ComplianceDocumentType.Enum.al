namespace Nubimancy.CoreFoundation.Trade;

enum 80031 ComplianceDocumentType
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
    value(2; SalesInvoice)
    {
        Caption = 'Sales Invoice';
    }
    value(3; TransferOrder)
    {
        Caption = 'Transfer Order';
    }
}
