namespace Nubimancy.AleQuality.Brewery;

page 62055 BreweryConsultationFactBox
{
    ApplicationArea = All;
    Caption = 'Consultation Records';
    PageType = ListPart;
    SourceTable = BreweryConsultationRecord;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ConsultationDate; Rec.ConsultationDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the consultation.';
                }
                field(Consultant; Rec.Consultant)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the consultant who conducted the visit.';
                }
                field(FollowUpRequired; Rec.FollowUpRequired)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether follow-up is required.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ViewDetails)
            {
                ApplicationArea = All;
                Caption = 'View Details';
                Image = View;
                RunObject = page BreweryConsultationCard;
                RunPageLink = ConsultationNo = field(ConsultationNo);
                ToolTip = 'Open the full consultation record.';
            }
        }
    }
}
