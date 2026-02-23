namespace Nubimancy.AleQuality.Brewery;

page 62054 BreweryConsultationList
{
    ApplicationArea = All;
    Caption = 'Brewery Consultations';
    PageType = List;
    CardPageId = BreweryConsultationCard;
    SourceTable = BreweryConsultationRecord;
    UsageCategory = Lists;
    AboutTitle = 'About Brewery Consultations';
    AboutText = 'Review all brewery consultation records. Filter by vendor or contract to track consultation history and follow-up actions for your brewery partnerships.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ConsultationNo; Rec.ConsultationNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the consultation record number.';
                }
                field(BreweryVendorNo; Rec.BreweryVendorNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewery vendor.';
                }
                field(ContractNo; Rec.ContractNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the related sourcing contract.';
                }
                field(ConsultationDate; Rec.ConsultationDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the consultation date.';
                }
                field(Consultant; Rec.Consultant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the consultant.';
                }
                field(FollowUpRequired; Rec.FollowUpRequired)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a follow-up is required.';
                }
                field(FollowUpDate; Rec.FollowUpDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the follow-up date.';
                }
                field(QualityImpactExpected; Rec.QualityImpactExpected)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a quality impact is expected.';
                }
            }
        }
    }
}
