namespace Nubimancy.CoreFoundation.Trade;

enum 80032 ComplianceValidationResult
{
    Extensible = true;
    Caption = 'Compliance Validation Result';

    value(0; Passed)
    {
        Caption = 'Passed';
    }
    value(1; Blocked)
    {
        Caption = 'Blocked';
    }
    value(2; Warning)
    {
        Caption = 'Warning';
    }
    value(3; PendingApproval)
    {
        Caption = 'Pending Approval';
    }
    value(4; Overridden)
    {
        Caption = 'Overridden';
    }
}
