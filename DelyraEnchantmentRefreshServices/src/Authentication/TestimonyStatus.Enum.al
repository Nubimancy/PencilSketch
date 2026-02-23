namespace Nubimancy.EnchantRefresh.Authentication;

enum 60020 TestimonyStatus
{
    Extensible = true;
    Caption = 'Testimony Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Engaged)
    {
        Caption = 'Engaged';
    }
    value(2; InPreparation)
    {
        Caption = 'In Preparation';
    }
    value(3; StatementSubmitted)
    {
        Caption = 'Statement Submitted';
    }
    value(4; TestimonyGiven)
    {
        Caption = 'Testimony Given';
    }
    value(5; CaseClosed)
    {
        Caption = 'Case Closed';
    }
}
