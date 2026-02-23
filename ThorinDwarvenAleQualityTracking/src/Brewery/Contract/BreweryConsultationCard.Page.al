namespace Nubimancy.AleQuality.Brewery;

page 62053 BreweryConsultationCard
{
    ApplicationArea = All;
    Caption = 'Brewery Consultation';
    PageType = Card;
    SourceTable = BreweryConsultationRecord;
    AboutTitle = 'About Brewery Consultations';
    AboutText = 'Record consultation visits with brewery partners. Document findings, recommendations, and follow-up requirements to maintain quality standards across the Port & Pour brewing network.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                    ToolTip = 'Specifies the date of the consultation visit.';
                }
                field(Consultant; Rec.Consultant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the consultant who conducted the visit.';
                }
            }
            group(Results)
            {
                Caption = 'Findings & Recommendations';

                field(Findings; Rec.Findings)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies the key findings from the consultation.';
                }
                field(Recommendations; Rec.Recommendations)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies the recommendations made to the brewery.';
                }
                field(QualityImpactExpected; Rec.QualityImpactExpected)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a quality improvement is expected from this consultation.';
                }
            }
            group(FollowUp)
            {
                Caption = 'Follow-Up';

                field(FollowUpRequired; Rec.FollowUpRequired)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a follow-up action is required.';
                }
                field(FollowUpDate; Rec.FollowUpDate)
                {
                    ApplicationArea = All;
                    Enabled = Rec.FollowUpRequired;
                    ToolTip = 'Specifies the target follow-up date.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }
}
