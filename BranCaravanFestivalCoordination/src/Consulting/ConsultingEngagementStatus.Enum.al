namespace Nubimancy.CaravanFestival.Consulting;

enum 52010 ConsultingEngagementStatus
{
    Extensible = true;
    Caption = 'Consulting Engagement Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Open)
    {
        Caption = 'Open';
    }
    value(2; InProgress)
    {
        Caption = 'In Progress';
    }
    value(3; PendingReview)
    {
        Caption = 'Pending Review';
    }
    value(4; Completed)
    {
        Caption = 'Completed';
    }
    value(5; Cancelled)
    {
        Caption = 'Cancelled';
    }
}
