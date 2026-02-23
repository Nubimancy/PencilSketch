namespace Nubimancy.CaravanFestival.Consulting;

enum 52009 ConsultingEngagementType
{
    Extensible = true;
    Caption = 'Consulting Engagement Type';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; CulturalBriefing)
    {
        Caption = 'Cultural Briefing';
    }
    value(2; CommerceRulesAdvisory)
    {
        Caption = 'Commerce Rules Advisory';
    }
    value(3; NegotiationSupport)
    {
        Caption = 'Negotiation Support';
    }
    value(4; MarketEntryReport)
    {
        Caption = 'Market Entry Report';
    }
}
