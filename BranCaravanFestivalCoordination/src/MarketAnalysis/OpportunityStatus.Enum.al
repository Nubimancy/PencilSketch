namespace Nubimancy.CaravanFestival.MarketAnalysis;

enum 52001 "Opportunity Status"
{
    Extensible = true;
    Caption = 'Opportunity Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Identified)
    {
        Caption = 'Identified';
    }
    value(2; Evaluating)
    {
        Caption = 'Evaluating';
    }
    value(3; "In Progress")
    {
        Caption = 'In Progress';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Abandoned)
    {
        Caption = 'Abandoned';
    }
}
