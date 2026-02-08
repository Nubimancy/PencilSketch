namespace Nubimancy.MultiHabitat.Research;

enum 58007 PublicationStatus
{
    Extensible = true;
    Caption = 'Publication Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Draft)
    {
        Caption = 'Draft';
    }
    value(2; Submitted)
    {
        Caption = 'Submitted';
    }
    value(3; UnderReview)
    {
        Caption = 'Under Review';
    }
    value(4; Accepted)
    {
        Caption = 'Accepted';
    }
    value(5; Published)
    {
        Caption = 'Published';
    }
    value(6; Rejected)
    {
        Caption = 'Rejected';
    }
}
