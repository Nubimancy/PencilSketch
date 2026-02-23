namespace Nubimancy.EnchantRefresh.Authentication;

enum 60019 FraudCaseStatus
{
    Extensible = true;
    Caption = 'Fraud Case Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Reported)
    {
        Caption = 'Reported';
    }
    value(2; UnderInvestigation)
    {
        Caption = 'Under Investigation';
    }
    value(3; ConfirmedFraud)
    {
        Caption = 'Confirmed Fraud';
    }
    value(4; Dismissed)
    {
        Caption = 'Dismissed';
    }
    value(5; PublicNoticeIssued)
    {
        Caption = 'Public Notice Issued';
    }
}
